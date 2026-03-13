import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/home_service/data/models/service_category_model.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';
import 'package:super_app/features/search/data/models/suggestion_model.dart';
import 'package:super_app/features/search/presentation/controller/search_bloc.dart';
import 'package:super_app/generated/l10n.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../../core/general_widgets/g_widget_search_txt_field.dart';
import '../../../../../core/services/services_locator.dart';
import '../../../../../core/utils/enums.dart';

class HsProvidersWidgetHeader extends StatefulWidget {
  const HsProvidersWidgetHeader(
      {super.key,
      required this.serviceCategoryModel,
      required this.onOpenDrawer,
      required this.onSubmitChanged,
      this.blockSuggestions = false,
      this.onTyping});
  final ServiceCategoryModel serviceCategoryModel;
  final Function() onOpenDrawer;
  final Function(String value) onSubmitChanged;
  // When true, the header should not show suggestions until user types again
  final bool blockSuggestions;
  // callback invoked when user types (onChanged) to notify parent
  final Function(String value)? onTyping;

  @override
  State<HsProvidersWidgetHeader> createState() =>
      _HsProvidersWidgetHeaderState();
}

class _HsProvidersWidgetHeaderState extends State<HsProvidersWidgetHeader> with RouteAware {
  final FocusNode focusNode = FocusNode();
  final TextEditingController search = TextEditingController();

  String _keyword = '';
  Timer? _suggestionsDebounce;
  List<SuggestionModel> _localSuggestions = [];
  bool _isLocalSuggestionsLoading = false;
  bool _allowSuggestions = true;
  int _suggestionsGen = 0;
  bool _blockAllSuggestionsLocal = false;


  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _searchFieldKey = GlobalKey();

  OverlayEntry? _overlayEntry;
  List<SuggestionModel> _inlineSuggestions = [];
  double _suggestionsTop = 0.0;

  void _removeOverlay() {
    try {
      _overlayEntry?.remove();
    } catch (_) {}
    _overlayEntry = null;
    if (_inlineSuggestions.isNotEmpty) {
      setState(() {
        _inlineSuggestions = [];
      });
    }
  }

  void _updateSuggestionPos() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final stackBox = _stackKey.currentContext?.findRenderObject() as RenderBox?;
      final fieldBox = _searchFieldKey.currentContext?.findRenderObject() as RenderBox?;
      if (stackBox != null && fieldBox != null) {
        final fieldOffset = fieldBox.localToGlobal(Offset.zero, ancestor: stackBox);
        final newTop = fieldOffset.dy + fieldBox.size.height;
        if (!mounted) return;
        setState(() {
          _suggestionsTop = newTop;
        });
      }
    });
  }

  void _showOverlay(List<SuggestionModel> suggestions) {
    _removeOverlay();

    // first check we are allowed to show suggestions and route is current and parent allows
    final route = ModalRoute.of(context);
    if (!_allowSuggestions || _blockAllSuggestionsLocal || widget.blockSuggestions || (route != null && !route.isCurrent)) return;

    // first try the real overlay
    final fieldBox = _searchFieldKey.currentContext?.findRenderObject() as RenderBox?;
    final overlay = Overlay.of(context)?.context.findRenderObject() as RenderBox?;
    if (fieldBox != null && overlay != null) {
      final fieldOffset = fieldBox.localToGlobal(Offset.zero, ancestor: overlay);
      final left = fieldOffset.dx;
      final top = fieldOffset.dy + fieldBox.size.height;
      final width = fieldBox.size.width;
      final maxHeight = min(280.0, MediaQuery.of(context).size.height * 0.5);

      _overlayEntry = OverlayEntry(builder: (context) {
        return Positioned(
          left: left,
          top: top,
          width: width,
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(8),
                child: Container(
                height: maxHeight,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView.separated(
              padding: EdgeInsets.zero,
              physics: ClampingScrollPhysics(),
              itemCount: suggestions.length,
              separatorBuilder: (_, __) => Divider(height: 1),
              itemBuilder: (context, index) {
                final s = suggestions[index];
                return ListTile(
                  title: Text(s.keyword),
                  trailing: Text('${s.count}'),
                  onTap: () {
                    search.text = s.keyword;
                    widget.onSubmitChanged(s.keyword);
                    _removeOverlay();
                    try {
                      context.read<SearchBloc>().add(ClearSuggestionsEvent());
                    } catch (_) {}
                    FocusScope.of(context).unfocus();
                  },
                );
              },
            ),
          ),
        ),
      );
    });

    try {
      Overlay.of(context)?.insert(_overlayEntry!);
      return;
    } catch (e) {
      // fallthrough to inline fallback
    }
    // Fallback: show inline positioned inside our stack (prevents layout shift)
    setState(() {
      _inlineSuggestions = suggestions;
    });
    _updateSuggestionPos();}
  }

  @override
  void initState() {
    super.initState();
    focusNode.addListener(() {
      if (!focusNode.hasFocus) _removeOverlay();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) App.routeObserver.subscribe(this, route);
  }

  @override
  void didUpdateWidget(covariant HsProvidersWidgetHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.blockSuggestions && widget.blockSuggestions) {
      // parent started blocking -> enforce locally and invalidate any in-flight requests
      setState(() {
        _blockAllSuggestionsLocal = true;
        _allowSuggestions = false;
        _localSuggestions = [];
        _isLocalSuggestionsLoading = false;
      });
      _suggestionsGen++;
      _removeOverlay();
    }
  }

  @override
  void dispose() {
    _removeOverlay();
    _suggestionsDebounce?.cancel();
    focusNode.removeListener(() {});
    focusNode.dispose();
    try { App.routeObserver.unsubscribe(this); } catch (_) {}
    super.dispose();
  }

  @override
  void didPushNext() {
    // hide suggestions when another route is pushed
    _removeOverlay();
    setState(() { _allowSuggestions = false; _localSuggestions = []; });
  }

  void _onSearchChanged(String value) {
    // notify parent that user typed (parent may unblock suggestions)
    widget.onTyping?.call(value);

    // each typing cycle gets a new generation token (invalidates prior requests)
    final int gen = ++_suggestionsGen;

    final String keyword = value.trim();
    setState(() {
      _keyword = value;
      // user typing again, allow suggestions
      _allowSuggestions = true;
      // clear any local enforced block
      _blockAllSuggestionsLocal = false;
    });
    _suggestionsDebounce?.cancel();

    if (widget.blockSuggestions) {
      print('HS suggestions blocked by parent for keyword: "$keyword"');
      _removeOverlay();
      setState(() {
        _localSuggestions = [];
        _isLocalSuggestionsLoading = false;
      });
      return;
    }

    if (keyword.length < 3) {
      // don't schedule API for short keywords
      print('HS API not called - short keyword: "$keyword"');
      setState(() {
        _localSuggestions = [];
        _isLocalSuggestionsLoading = false;
      });
      _removeOverlay();
      return;
    }

    final int capturedGen = gen;
    _suggestionsDebounce = Timer(const Duration(milliseconds: 300), () async {
      print('HS API lookup keyword: "$keyword"');
      setState(() {
        _isLocalSuggestionsLoading = true;
        _localSuggestions = [];
      });
      final result = await sl<GetSuggestionsUc>().call(GetSuggestionsUcParameters(keyWord: keyword, type: 'home_services'));

      // ignore responses from previous generations (stale)
      if (capturedGen != _suggestionsGen) {
        print('HS suggestions response ignored due to generation mismatch (got $capturedGen, current $_suggestionsGen)');
        setState(() {
          _isLocalSuggestionsLoading = false;
          _localSuggestions = [];
        });
        return;
      }

      result.fold((l) {
        setState(() {
          _isLocalSuggestionsLoading = false;
          _localSuggestions = [];
        });
        print('HS suggestions API error: $l');
      }, (r) {
        print('HS suggestions API count: ${r.length}');
        setState(() {
          _isLocalSuggestionsLoading = false;
          _localSuggestions = (!_allowSuggestions || widget.blockSuggestions) ? [] : r;
        });
        if (r.isNotEmpty && _allowSuggestions && !widget.blockSuggestions) _showOverlay(r);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    Widget stack = Stack(
      key: _stackKey,
      clipBehavior: Clip.none,
      children: [
        Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 20, right: 20, top: 25, bottom: 22),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.arrow_back,
                          color: isLight ? Colors.black : Colors.white, size: 25)),
                  Text(widget.serviceCategoryModel.name ?? S.of(context).categories,
                      style: AppFontStyle(fontWeight: FontWeight.bold, fontSize: 22).getFontStyle()),
                  SizedBox()
                ],
              ),
            ),
            GWidgetDivider(height: 10),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Container(
                key: _searchFieldKey,
                child: GWidgetSearchTxtField(
                  focusNode: focusNode,
                  openDrawer: widget.onOpenDrawer,
                  prefix: search.text.isEmpty
                      ? null
                      : InkWell(
                          onTap: () {
                            setState(() {
                              search.clear();
                              focusNode.unfocus();
                              widget.onSubmitChanged(search.text);
                            });
                          },
                          child: Icon(Icons.clear)),
                  controller: search,
                  onSubmitted: (value) {
                    // ensure suggestions are blocked and overlays removed before opening drawer

                    // cancel any pending suggestion fetch and prevent later results
                    _suggestionsDebounce?.cancel();
                    // increment generation to invalidate any in-flight responses
                    _suggestionsGen++;
                    // locally enforce block until typing
                    _blockAllSuggestionsLocal = true;
                    // disable suggestions before triggering the search to avoid race conditions
                    _allowSuggestions = false;
                    _removeOverlay();
                    setState(() { _localSuggestions = []; _isLocalSuggestionsLoading = false; });
                    try { context.read<SearchBloc>().add(ClearSuggestionsEvent()); } catch (_) {}
                    FocusScope.of(context).unfocus();
                    widget.onSubmitChanged(value);
                  },


                  onChanged: _onSearchChanged,
                ),
              ),
            ),
          ],
        ),

        // Inline fallback suggestions (positioned to avoid layout shifts)
        if (_inlineSuggestions.isNotEmpty)
          Positioned(
            top: _suggestionsTop,
            left: 20,
            right: 20,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(8),
                child: Container(
                constraints: BoxConstraints(maxHeight: min(280.0, MediaQuery.of(context).size.height * 0.5)),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  itemCount: _inlineSuggestions.length,
                  separatorBuilder: (_, __) => Divider(height: 1),
                  itemBuilder: (context, index) {
                    final s = _inlineSuggestions[index];
                    return ListTile(
                      title: Text(s.keyword),
                      trailing: Text('${s.count}'),
                      onTap: () {
                        search.text = s.keyword;
                        widget.onSubmitChanged(s.keyword);
                        _removeOverlay();
                        try {
                          context.read<SearchBloc>().add(ClearSuggestionsEvent());
                        } catch (_) {}
                        FocusScope.of(context).unfocus();
                      },
                    );
                  },
                ),
              ),
            ),
          ),
      ],
    );

    final hasSearchBloc = context.findAncestorWidgetOfExactType<BlocProvider<SearchBloc>>() != null;

    if (hasSearchBloc) {
      return BlocListener<SearchBloc, SearchState>(
        listener: (context, state) {
          if (!_allowSuggestions || _blockAllSuggestionsLocal) {
            _removeOverlay();
            return;
          }
          if (widget.blockSuggestions) {
            _removeOverlay();
            return;
          }
          if (_keyword.trim().length < 3) {
            _removeOverlay();
            return;
          }
          if (state.suggestionsRequestState == RequestState.loading) {
            _removeOverlay();
            return;
          }
          if (state.suggestions.isEmpty) {
            _removeOverlay();
            return;
          }
          _showOverlay(state.suggestions);
        },
        child: stack,
      );
    }

    return stack;
  }
}
