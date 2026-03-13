import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';
import 'package:super_app/features/search/data/models/suggestion_model.dart';
import 'package:super_app/features/search/presentation/controller/search_bloc.dart';
import 'package:super_app/core/services/services_locator.dart';
import 'package:super_app/core/utils/enums.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_search_txt_field.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class CarsWidgetTop extends StatefulWidget {
  const CarsWidgetTop(
      {super.key,
      required this.onOpenDrawer,
      required this.search,
      required this.onSearch});
  final Function() onOpenDrawer;
  final TextEditingController search;
  final Function() onSearch;

  @override
  State<CarsWidgetTop> createState() => _CarsWidgetTopState();
}

class _CarsWidgetTopState extends State<CarsWidgetTop> with RouteAware {
  final FocusNode focusNode = FocusNode();

  String _keyword = '';
  Timer? _suggestionsDebounce;
  List<SuggestionModel> _localSuggestions = [];
  bool _isLocalSuggestionsLoading = false;

  // prevent showing stale suggestions after submit
  bool _allowSuggestions = true;

  // Keys and positioning for overlay suggestions
  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _searchFieldKey = GlobalKey();

  OverlayEntry? _overlayEntry;

  void _removeOverlay() {
    try {
      _overlayEntry?.remove();
    } catch (_) {}
    _overlayEntry = null;
  }

  void _showOverlay(List<SuggestionModel> suggestions) {
    _removeOverlay();

    // compute field position & size in global coordinates
    final fieldBox = _searchFieldKey.currentContext?.findRenderObject() as RenderBox?;
    final overlay = Overlay.of(context)?.context.findRenderObject() as RenderBox?;
    if (fieldBox == null || overlay == null) return;
    final fieldOffset = fieldBox.localToGlobal(Offset.zero, ancestor: overlay);
    final left = fieldOffset.dx;
    final top = fieldOffset.dy + fieldBox.size.height;
    final width = fieldBox.size.width;
    // Ensure maxHeight is at least enough to show 4 items when possible
    final double itemHeight = 56.0; // approximate ListTile height
    final double maxHeight = min(280.0, max(MediaQuery.of(context).size.height * 0.5, 4 * itemHeight));

    // only show overlay if this route is still active and suggestions allowed
    final route = ModalRoute.of(context);
    if (!_allowSuggestions || (route != null && !route.isCurrent)) return;

    _overlayEntry = OverlayEntry(builder: (context) {
      final double desiredHeight = min(maxHeight, (suggestions.length >= 4 ? 4 * itemHeight : suggestions.length * itemHeight));

      return Positioned(
        left: left,
        top: top,
        width: width,
        child: Material(
          elevation: 8,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            height: desiredHeight,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView.separated(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: ClampingScrollPhysics(),
              itemCount: suggestions.length,
              separatorBuilder: (_, __) => Divider(height: 1),
              itemBuilder: (context, index) {
                final s = suggestions[index];
                return ListTile(
                  title: Text(s.keyword),
                  trailing: Text('${s.count}'),
                  onTap: () {
                    // remove overlay immediately so it doesn't remain visible during search
                    _removeOverlay();
                    try {
                      context.read<SearchBloc>().add(ClearSuggestionsEvent());
                    } catch (_) {}
                    widget.search.text = s.keyword;
                    widget.onSearch();
                    FocusScope.of(context).unfocus();
                  },
                );
              },
            ),
          ),
        ),
      );
    });

    Overlay.of(context)?.insert(_overlayEntry!);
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
    if (route is PageRoute) {
      App.routeObserver.subscribe(this, route);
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
    // another route was pushed on top -> hide suggestions
    _removeOverlay();
    _allowSuggestions = false;
  }

  void _onSearchChanged(String value) {
    setState(() {
      _keyword = value;
      // user typed -> allow suggestions
      _allowSuggestions = true;
    });
    _suggestionsDebounce?.cancel();
    _suggestionsDebounce = Timer(const Duration(milliseconds: 300), () async {
      final hasBloc = context.findAncestorWidgetOfExactType<BlocProvider<SearchBloc>>() != null;
      if (value.trim().length >= 3) {
        if (hasBloc) {
          try {
            context.read<SearchBloc>().add(GetSuggestionsEvent(getSuggestionsUcParameters: GetSuggestionsUcParameters(keyWord: value, type: 'cars')));
          } catch (_) {}
          // ensure any previous overlay is removed; new overlay will be shown by BlocListener
          _removeOverlay();
        } else {
          setState(() {
            _isLocalSuggestionsLoading = true;
            _localSuggestions = [];
          });
          final result = await sl<GetSuggestionsUc>().call(GetSuggestionsUcParameters(keyWord: value, type: 'cars'));
          result.fold((l) {
            setState(() {
              _isLocalSuggestionsLoading = false;
              _localSuggestions = [];
            });
          }, (r) {
            print('Cars main local suggestions count: ${r.length}');
            setState(() {
              _isLocalSuggestionsLoading = false;
              _localSuggestions = _allowSuggestions ? r : [];
            });
            if (_allowSuggestions) _showOverlay(r);
          });
        }
      } else {
        if (hasBloc) {
          try {
            context.read<SearchBloc>().add(ClearSuggestionsEvent());
          } catch (_) {}
        } else {
          setState(() {
            _localSuggestions = [];
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasSearchBloc = context.findAncestorWidgetOfExactType<BlocProvider<SearchBloc>>() != null;

    Widget stack = Stack(
      key: _stackKey,
      alignment: Alignment.bottomCenter,
      children: [
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 129,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(ImgAsset.carBackground),
                      fit: BoxFit.cover)),
            ),
            Container(
              width: double.infinity,
              height: 129,
              color: Colors.black.withValues(alpha: 0.65),
            )
          ],
        ),
        Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        child: Icon(Icons.arrow_back,
                            color: Colors.white, size: 28)),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  SizedBox(width: 10),
                  Expanded(
                      child: Container(
                        key: _searchFieldKey,
                        child: GWidgetSearchTxtField(
                          focusNode: focusNode,
                          openDrawer: widget.onOpenDrawer,
                          controller: widget.search,
                          onSubmitted: (value) {
                            // cancel any pending suggestion fetch and prevent later results
                            _suggestionsDebounce?.cancel();
                            // disable suggestions before triggering the search
                            _allowSuggestions = false;
                            _removeOverlay();
                            try { context.read<SearchBloc>().add(ClearSuggestionsEvent()); } catch (_) {}
                            widget.onSearch();
                          },
                          onChanged: _onSearchChanged,
                        ),
                      )),
                ],
              ),

              // SizedBox(height: 20),


              // SizedBox(height: 20),
              // Text(S.of(context).get_your_dream_car,
              //     style: AppFontStyle(
              //             color: AppColors.primary.withValues(alpha: 0.8),
              //             fontSize: 12.9,
              //             fontWeight: FontWeight.w500)
              //         .getFontStyle()),
              // SizedBox(height: 4),
              // Text(S.of(context).buy_your_car_in_minutes,
              //     style: AppFontStyle(
              //             color: Colors.white,
              //             fontSize: 21,
              //             fontWeight: FontWeight.bold)
              //         .getFontStyle()),
            ],
          ),
        ),

        // Overlay will render suggestions; remove inline Positioned block
        // we still show nothing here; BlocListener below will insert/update overlay as needed

      ],
    );

    if (hasSearchBloc) {
      return BlocListener<SearchBloc, SearchState>(
        listener: (context, state) {
          if (!_allowSuggestions) {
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
