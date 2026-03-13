import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';
import 'package:super_app/features/search/data/models/suggestion_model.dart';
import 'package:super_app/features/search/presentation/controller/search_bloc.dart';
import 'package:super_app/core/services/services_locator.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../../core/general_widgets/g_widget_search_txt_field.dart';
import '../../../../../generated/l10n.dart';

class CarsSearchWidgetTop extends StatefulWidget {
  const CarsSearchWidgetTop({
    super.key,
    required this.title,
    this.image,
    required this.models,
    required this.modelsLoading,
    required this.onModelChanged,
    this.modelIndex,
    required this.search,
    required this.onSubmittedSeach,
    required this.onOpenDrawer,
  });

  final String title;
  final String? image;
  final bool modelsLoading;
  final List<CarMakeModel> models;
  final Function(int index) onModelChanged;
  final int? modelIndex;
  final TextEditingController search;
  final Function(String value) onSubmittedSeach;
  final Function() onOpenDrawer;

  @override
  State<CarsSearchWidgetTop> createState() => _CarsSearchWidgetTopState();
}

class _CarsSearchWidgetTopState extends State<CarsSearchWidgetTop> with RouteAware {
  final FocusNode focusNode = FocusNode();

  String _keyword = '';
  Timer? _suggestionsDebounce;
  List<SuggestionModel> _localSuggestions = [];
  bool _isLocalSuggestionsLoading = false;

  // prevent showing stale suggestions after submit
  bool _allowSuggestions = true;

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
    _suggestionsDebounce?.cancel();
    focusNode.dispose();
    try { App.routeObserver.unsubscribe(this); } catch (_) {}
    super.dispose();
  }

  @override
  void didPushNext() {
    // another route was pushed on top -> hide/clear suggestions
    setState(() {
      _localSuggestions = [];
      _allowSuggestions = false;
    });
    FocusScope.of(context).unfocus();
  }

  void _onSearchChanged(String value) {
    print('Cars search changed: $value');
    setState(() => _keyword = value);
    _suggestionsDebounce?.cancel();
    _suggestionsDebounce = Timer(const Duration(milliseconds: 300), () async {
      final hasBloc = context.findAncestorWidgetOfExactType<BlocProvider<SearchBloc>>() != null;
      if (value.trim().length >= 3) {
        if (hasBloc) {
          try {
            context.read<SearchBloc>().add(GetSuggestionsEvent(
                getSuggestionsUcParameters: GetSuggestionsUcParameters(keyWord: value, type: 'cars')));
          } catch (_) {}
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
            print('Cars local suggestions count: ${r.length}');
            setState(() {
              _isLocalSuggestionsLoading = false;
              // only keep local suggestions if suggestions are allowed
              _localSuggestions = _allowSuggestions ? r : [];
            });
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
    final isLight = ThemeControllerProvider.of(context).isLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.only(left: 20, right: 20, top: 25, bottom: 22),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.arrow_back,
                  color: isLight ? Colors.black : Colors.white,
                  size: 25,
                ),
              ),
              Row(
                children: [
                  if (widget.image != null) const SizedBox(width: 6),
                  if (widget.image != null)
                    CircleAvatar(
                      radius: 14,
                      backgroundImage: NetworkImage(widget.image!),
                    ),
                  SizedBox(width: 10),
                  Text(
                    widget.title,
                    style:
                        AppFontStyle(fontWeight: FontWeight.bold, fontSize: 15)
                            .getFontStyle(),
                  ),
                ],
              ),
              const SizedBox(),
            ],
          ),
        ),
        const GWidgetDivider(height: 10),
        const SizedBox(height: 20),
        GWidgetSearchTxtField(
          openDrawer: widget.onOpenDrawer,
          controller: widget.search,
          onSubmitted: (value) {
            // cancel any pending suggestion fetch and prevent later results
            _suggestionsDebounce?.cancel();
            _allowSuggestions = false;
            setState(() { _localSuggestions = []; });
            try { context.read<SearchBloc>().add(ClearSuggestionsEvent()); } catch (_) {}
            FocusScope.of(context).unfocus();
            widget.onSubmittedSeach(value);
          },
          onChanged: (value) {
            setState(() {
              _keyword = value;
              _allowSuggestions = true; // typing -> allow suggestions
            });
            _onSearchChanged(value);
          },
          focusNode: focusNode,
        ),
        const SizedBox(height: 8),

        // Suggestions (same style as Start page)
        Container(
          // small height placeholder; actual height is determined in child
          child: Builder(builder: (context) {
            final hasSearchBloc = context.findAncestorWidgetOfExactType<BlocProvider<SearchBloc>>() != null;

            if (hasSearchBloc) {
              return BlocBuilder<SearchBloc, SearchState>(builder: (context, state) {
                if (!_allowSuggestions) return SizedBox.shrink();
                if (_keyword.trim().length < 3) return SizedBox.shrink();
                if (state.suggestionsRequestState == RequestState.loading) {
                  return SizedBox();
                }
                if (state.suggestions.isEmpty) return SizedBox.shrink();
                final double maxHeight = min(160.0, MediaQuery.of(context).size.height * 0.25);
                return Material(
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
                      itemCount: state.suggestions.length,
                      separatorBuilder: (_, __) => Divider(height: 1),
                      itemBuilder: (context, index) {
                        final s = state.suggestions[index];
                        return ListTile(
                          title: Text(s.keyword),
                          trailing: Text('${s.count}'),
                          onTap: () {
                            widget.search.text = s.keyword;
                            widget.onSubmittedSeach(s.keyword);
                            try {
                              context.read<SearchBloc>().add(ClearSuggestionsEvent());
                            } catch (_) {}
                            FocusScope.of(context).unfocus();
                          },
                        );
                      },
                    ),
                  ),
                );
              });
            }

            if (!_allowSuggestions) return SizedBox.shrink();
            if (_keyword.trim().length < 3) return SizedBox.shrink();
            if (_isLocalSuggestionsLoading) return SizedBox(height: 36, child: Center(child: SizedBox()));
            if (_localSuggestions.isEmpty) return SizedBox.shrink();
            final double maxHeight = min(160.0, MediaQuery.of(context).size.height * 0.25);
            return Material(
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
                  itemCount: _localSuggestions.length,
                  separatorBuilder: (_, __) => Divider(height: 1),
                  itemBuilder: (context, index) {
                    final s = _localSuggestions[index];
                    return ListTile(
                      title: Text(s.keyword),
                      trailing: Text('${s.count}'),
                      onTap: () {
                        widget.search.text = s.keyword;
                        widget.onSubmittedSeach(s.keyword);
                        setState(() => _localSuggestions = []);
                        FocusScope.of(context).unfocus();
                      },
                    );
                  },
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            S.of(context).models,
            style: AppFontStyle(fontSize: 24, fontWeight: FontWeight.w900)
                .getFontStyle(),
          ),
        ),
        const SizedBox(height: 15),

        /// Models list with animated shimmer while loading
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SizedBox(
            height: 40,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              child: widget.modelsLoading
                  ? ListView.builder(
                      key: const ValueKey('skeletons'),
                      scrollDirection: Axis.horizontal,
                      itemCount: 8,
                      itemBuilder: (_, __) => GShimmer(
                        child: _ModelChipSkeleton(isLight: isLight),
                      ),
                    )
                  : ListView.builder(
                      key: const ValueKey('content'),
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.models.length,
                      itemBuilder: (_, index) => _ModelWidget(
                        carMakeModel: widget.models[index],
                        modelPicked: widget.modelIndex == index,
                        onTap: () {
                          widget.onModelChanged(index);
                        },
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ModelWidget extends StatelessWidget {
  const _ModelWidget(
      {required this.carMakeModel,
      required this.onTap,
      required this.modelPicked});
  final Function() onTap;
  final bool modelPicked;
  final CarMakeModel carMakeModel;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: modelPicked
              ? AppColors.primary
              : isLight
                  ? Colors.white
                  : Colors.white12,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          children: [
            if (carMakeModel.imageSource != null &&
                carMakeModel.imageSource!.isNotEmpty)
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(carMakeModel.imageSource!),
                backgroundColor: isLight ? Colors.grey[300] : Colors.grey,
              )
            else
              CircleAvatar(
                radius: 18,
                backgroundColor: isLight ? Colors.grey[300] : Colors.grey[700],
              ),
            const SizedBox(width: 5),
            Text(
              '${carMakeModel.name ?? ''} ${carMakeModel.carsCount == null ? '' : '(${carMakeModel.carsCount})'}',
              style: AppFontStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: modelPicked ? Colors.white : null)
                  .getFontStyle(),
            ),
          ],
        ),
      ),
    );
  }
}

/// ---------------------- Shimmer (no external packages) ----------------------

class GShimmer extends StatefulWidget {
  const GShimmer({
    super.key,
    required this.child,
    this.base,
    this.highlight,
    this.speed = 1500,
  });

  final Widget child;
  final Color? base;
  final Color? highlight;
  final int speed; // milliseconds for one sweep

  @override
  State<GShimmer> createState() => _GShimmerState();
}

class _GShimmerState extends State<GShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: Duration(milliseconds: widget.speed))
    ..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = widget.base ?? Colors.grey.shade300;
    final hi = widget.highlight ?? Colors.grey.shade100;

    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) {
        // Move from left (-width) to right (width * 2) so the bright band sweeps across.
        final double dx =
            Tween<double>(begin: -1.0, end: 2.0).transform(_c.value);

        return ShaderMask(
          shaderCallback: (rect) {
            return LinearGradient(
              begin: Alignment(-1, -0.2),
              end: Alignment(1, 0.2),
              colors: [base, hi, base],
              stops: const [0.35, 0.50, 0.65],
              transform: _GradientTranslate(rect.width * dx),
            ).createShader(rect);
          },
          blendMode: BlendMode.srcATop,
          child: widget.child,
        );
      },
    );
  }
}

class _GradientTranslate extends GradientTransform {
  const _GradientTranslate(this.dx);
  final double dx;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(dx, 0.0, 0.0);
  }
}

/// ---------------------- Skeleton chip used during loading ----------------------

class _ModelChipSkeleton extends StatelessWidget {
  const _ModelChipSkeleton({required this.isLight});
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: isLight ? Colors.white : Colors.white12,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isLight ? Colors.grey[300] : Colors.grey[700],
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            height: 16,
            width: 90,
            decoration: BoxDecoration(
              color: isLight ? Colors.grey[300] : Colors.grey[700],
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ],
      ),
    );
  }
}
