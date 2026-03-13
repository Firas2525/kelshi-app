import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';
import 'package:super_app/features/search/data/models/suggestion_model.dart';
import 'package:super_app/features/search/presentation/controller/search_bloc.dart';

import '../../configs/app_colors.dart';
import '../../configs/app_font_style.dart';
import 'g_widget_search_txt_field.dart';
import '../services/services_locator.dart';

class GWidgetHeaderImage extends StatefulWidget {
  const GWidgetHeaderImage(
      {super.key,
      required this.onOpenDrawer,
      required this.onSearchSubmit,
      required this.imgAsset,
      required this.text,
      required this.innerText,
      required this.search,
      this.enableSuggestions = false,
      this.suggestionType});
  final Function() onOpenDrawer;
  final Function(String value) onSearchSubmit;
  final String imgAsset;
  final String text;
  final String innerText;
  final TextEditingController search;

  // New options
  final bool enableSuggestions;
  final String? suggestionType;

  @override
  State<GWidgetHeaderImage> createState() => _GWidgetHeaderImageState();
}

class _GWidgetHeaderImageState extends State<GWidgetHeaderImage> {
  final FocusNode focusNode = FocusNode();

  String _keyword = '';
  Timer? _suggestionsDebounce;
  List<SuggestionModel> _localSuggestions = [];
  bool _isLocalSuggestionsLoading = false;

  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _searchFieldKey = GlobalKey();
  OverlayEntry? _overlayEntry;
  List<SuggestionModel> _inlineSuggestions = [];
  double _suggestionsTop = 0.0;

  @override
  void initState() {
    super.initState();
    focusNode.addListener(() {
      if (!focusNode.hasFocus) _removeOverlay();
    });
  }

  @override
  void dispose() {
    _removeOverlay();
    _suggestionsDebounce?.cancel();
    focusNode.dispose();
    super.dispose();
  }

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

    final fieldBox = _searchFieldKey.currentContext?.findRenderObject() as RenderBox?;
    final overlay = Overlay.of(context)?.context.findRenderObject() as RenderBox?;
    if (fieldBox != null && overlay != null) {
      final fieldOffset = fieldBox.localToGlobal(Offset.zero, ancestor: overlay);
      final left = fieldOffset.dx;
      final top = fieldOffset.dy + fieldBox.size.height;
      final width = fieldBox.size.width;
      final maxHeight = min(120.0, MediaQuery.of(context).size.height * 0.25);

      _overlayEntry = OverlayEntry(builder: (context) {
        return Positioned(
          left: left,
          top: top+2,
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
                      widget.search.text = s.keyword;
                      widget.onSearchSubmit(s.keyword);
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
        // fallthrough
      }
    }

    // inline fallback
    setState(() {
      _inlineSuggestions = suggestions;
    });
    _updateSuggestionPos();
  }

  void _onSearchChanged(String value) {
    if (!widget.enableSuggestions) return;

    final String keyword = value.trim();
    setState(() => _keyword = value);
    _suggestionsDebounce?.cancel();

    if (keyword.length < 3) {
      print('Header API not called - short keyword: "$keyword"');
      setState(() {
        _localSuggestions = [];
        _isLocalSuggestionsLoading = false;
      });
      _removeOverlay();
      return;
    }

    _suggestionsDebounce = Timer(const Duration(milliseconds: 300), () async {
      print('Header API lookup keyword: "$keyword" type: ${widget.suggestionType ?? 'home_services'}');
      setState(() {
        _isLocalSuggestionsLoading = true;
        _localSuggestions = [];
      });
      final result = await sl<GetSuggestionsUc>().call(GetSuggestionsUcParameters(keyWord: keyword, type: widget.suggestionType ?? 'home_services'));
      result.fold((l) {
        setState(() {
          _isLocalSuggestionsLoading = false;
          _localSuggestions = [];
        });
        print('Header suggestions API error: $l');
      }, (r) {
        print('Header suggestions API count: ${r.length}');
        setState(() {
          _isLocalSuggestionsLoading = false;
          _localSuggestions = r;
        });
        if (r.isNotEmpty) _showOverlay(r);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      key: _stackKey,
      alignment: Alignment.bottomCenter,
      children: [
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 210,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(widget.imgAsset), fit: BoxFit.cover)),
            ),
            Container(
              width: double.infinity,
              height: 210,
              color: Colors.black.withValues(alpha: 0.55),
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
                        prefix: widget.search.text.isEmpty
                            ? null
                            : InkWell(
                                onTap: () {
                                  setState(() {
                                    widget.search.clear();
                                    focusNode.unfocus();
                                    widget.onSearchSubmit(widget.search.text);
                                  });
                                },
                                child: Icon(Icons.clear)),
                        controller: widget.search,
                        onChanged: (value) {
                          setState(() {});
                          _onSearchChanged(value);
                        },
                        onSubmitted: (value) {
                          widget.onSearchSubmit(value);
                          setState(() {});
                          _removeOverlay();
                        },
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(height: 20),
              Text(widget.innerText,
                  style: AppFontStyle(
                          color: AppColors.primary.withValues(alpha: 0.8),
                          fontSize: 12.9,
                          fontWeight: FontWeight.w500)
                      .getFontStyle()),
              SizedBox(height: 4),
              Text(widget.text,
                  style: AppFontStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold)
                      .getFontStyle()),
            ],
          ),
        ),

        if (_inlineSuggestions.isNotEmpty)
          Positioned(
            top: _suggestionsTop,
            left: 20,
            right: 20,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                constraints: BoxConstraints(maxHeight: min(160.0, MediaQuery.of(context).size.height * 0.25)),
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
                        widget.search.text = s.keyword;
                        widget.onSearchSubmit(s.keyword);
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
  }
}
