import 'package:flutter/material.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';
import 'package:super_app/features/cars/presentation/screens/cars_search_scr.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

/// Lightweight shimmer you can reuse anywhere (no packages).
class Shimmer extends StatefulWidget {
  const Shimmer(
      {super.key,
      required this.child,
      this.baseColor,
      this.highlightColor,
      this.duration = const Duration(seconds: 2)});
  final Widget child;
  final Color? baseColor;
  final Color? highlightColor;
  final Duration duration;

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: widget.duration)..repeat();
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = widget.baseColor ?? Colors.grey.shade300;
    final highlight = widget.highlightColor ?? Colors.grey.shade100;

    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final percent = _c.value;
        return ShaderMask(
          shaderCallback: (rect) {
            final width = rect.width;
            final dx = (width * 2 * percent) - width;
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [base, highlight, base],
              stops: const [0.35, 0.5, 0.65],
              transform: GradientTranslation(dx, 0),
            ).createShader(rect);
          },
          blendMode: BlendMode.srcATop,
          child: widget.child,
        );
      },
    );
  }
}

/// Your original widget, with a loading state + shimmer placeholders.
class CarsWidgetMakes extends StatelessWidget {
  const CarsWidgetMakes({
    super.key,
    this.isLoading = false,
    required this.brands,
  });

  final bool isLoading;
  final List<CarMakeModel> brands;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).brands,
            style: AppFontStyle(fontSize: 18, fontWeight: FontWeight.w900)
                .getFontStyle(),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 110,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              child: isLoading
                  ? _ShimmerListPlaceholder(key: const ValueKey('loading'))
                  : _BrandsList(brands: brands, key: const ValueKey('content')),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandsList extends StatelessWidget {
  const _BrandsList({super.key, required this.brands});
  final List<CarMakeModel> brands;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: brands.length,
      separatorBuilder: (_, __) => const SizedBox(width: 10),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () async {
            await Navigator.pushNamed(context, CarsSearchScr.route,
                arguments:
                    CarsSearchArgu(carMakeModel: brands[index]).toArgu());
          },
          child: Column(
            children: [
              CircleAvatar(
                backgroundColor: isLight ? Colors.white : Colors.white12,
                radius: 30,
                child: brands[index].image == null
                    ? Icon(Icons.car_crash_outlined)
                    : SizedBox(
                        width: 45,
                        height: 45,
                        child: NetworkImageWithFallback(
                            fontSize: 10, imageUrl: brands[index].image!,
                          defaultImg: ImgAsset.carDefaultImage,
                        ),
                      ),
              ),
              const SizedBox(height: 5),
              Text(brands[index].name ?? '',
                  style: AppFontStyle(fontSize: 14).getFontStyle()),
            ],
          ),
        );
      },
    );
  }
}

class _ShimmerListPlaceholder extends StatelessWidget {
  const _ShimmerListPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    return Shimmer(
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 12,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          return Column(
            children: [
              // circle skeleton
              Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isLight ? Colors.white : Colors.white12)),
              const SizedBox(height: 5),
              // text bar skeleton
              Container(
                  width: 60,
                  height: 14,
                  decoration: BoxDecoration(
                      color: isLight ? Colors.white : Colors.white12,
                      borderRadius: BorderRadius.circular(6))),
            ],
          );
        },
      ),
    );
  }
}

/// Helper to move gradient horizontally
class GradientTranslation extends GradientTransform {
  final double dx, dy;
  const GradientTranslation(this.dx, this.dy);
  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.identity()..translate(dx, dy);
}
