import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_functions/g_fun_convert.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/general_widgets/g_widget_call_buttons.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../salon/presentation/widgets/review_widgets/review_widget_total.dart';
import '../../../user/presentation/screens/login_scr.dart';
import '../screens/hs_book_scr.dart';
import 'hs_widget_save_icon.dart';

class HsWidgetServiceCard extends StatelessWidget {
  const HsWidgetServiceCard(
      {super.key, required this.homeServiceModel, this.width, this.margin});

  final GModelService homeServiceModel;
  final double? width;
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) {
    final bool isLight = ThemeControllerProvider.of(context).isLight;

    return GestureDetector(
      onTap: () async {
        await Navigator.pushNamed(context, HsBookScr.route,
            arguments:
                HsBookArgu(serviceID: homeServiceModel.id ?? -1).toArgu());
        // if (App.userModel.token == null) {
        //   Navigator.pushNamed(context, LoginScr.route);
        //   return;
        // } else {
        //   await Navigator.pushNamed(context, HsBookScr.route,
        //       arguments:
        //           HsBookArgu(serviceID: homeServiceModel.id ?? -1).toArgu());
        // }
      },
      child: Container(
        width: width ?? 272,
        height: 320,
        margin: margin ?? const EdgeInsets.only(left: 25),
        decoration: BoxDecoration(
          color: isLight ? Colors.white : Colors.white12,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                homeServiceModel.image == null
                    ? Opacity(
                        opacity: 0.6,
                        child: SizedBox(
                            width: 272,
                            height: 120,
                            child: Container(
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        fit: BoxFit.cover,
                                        image: AssetImage(
                                            ImgAsset.serviceDefaultImage))))),
                      )
                    : ImageCarousel(
                        images: [NetworkImage(homeServiceModel.image!)],
                        width: width ?? 272,
                        height: 120,
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(10)),
                      ),
                if (homeServiceModel.id != null && App.userModel.token != null)
                  HsWidgetSaveIcon(id: homeServiceModel.id!)
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      homeServiceModel.name ?? S.of(context).home_services,
                      style: AppFontStyle(fontWeight: FontWeight.bold)
                          .getFontStyle(),
                    ),
                    if (homeServiceModel.price != null)
                      Text(
                        '${GFunConvert.convertPriceType(homeServiceModel.priceType)} : ${homeServiceModel.price ?? S.of(context).price_not_announced}',
                        style: AppFontStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ).getFontStyle(),
                      ),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: Colors.grey,
                          size: 19,
                        ),
                        Expanded(
                          child: Text(
                            homeServiceModel.business?.address ??
                                S.of(context).location,
                            maxLines: 1,
                            overflow: TextOverflow.clip,
                            style: AppFontStyle(
                              color: Colors.grey,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ).getFontStyle(),
                          ),
                        ),
                      ],
                    ),
                    ReviewWidgetTotal(
                      avgRate: double.parse(homeServiceModel.rate ?? '0'),
                      totalReviews: homeServiceModel.reviw?.length ?? 0,
                    ),
                    GWidgetCallButtons(
                      phone: homeServiceModel.business?.phone ?? '',
                      id: -1,
                      saveLeads: false,
                      isProp: false,
                      onBook: () async {
                        if (App.userModel.token == null) {
                          Navigator.pushNamed(context, LoginScr.route);
                          return;
                        } else {
                          await Navigator.pushNamed(context, HsBookScr.route,
                              arguments: HsBookArgu(
                                      serviceID: homeServiceModel.id ?? -1)
                                  .toArgu());
                        }
                      },
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HsWidgetServiceCardSkelton extends StatelessWidget {
  const HsWidgetServiceCardSkelton({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLight = ThemeControllerProvider.of(context).isLight;
    final Color base = isLight ? Colors.grey.shade300 : Colors.grey.shade700;

    return Container(
      width: 272,
      height: 320,
      margin: const EdgeInsets.only(left: 25),
      decoration: BoxDecoration(
        color: isLight ? Colors.white : Colors.white12,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder
          Container(
            width: 272,
            height: 120,
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(10)),
              color: base,
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // title placeholder
                  _skeletonLine(width: 160, height: 12, color: base),
                  // price placeholder
                  _skeletonLine(width: 120, height: 12, color: base),
                  // location row placeholder
                  Row(
                    children: [
                      Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: base,
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _skeletonLine(
                            width: double.infinity, height: 10, color: base),
                      ),
                    ],
                  ),
                  // reviews placeholder
                  _skeletonLine(width: 90, height: 12, color: base),
                  // buttons row placeholder
                  Row(
                    children: [
                      Expanded(
                        child: _skeletonRoundedBox(
                          height: 30,
                          color: base,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _skeletonRoundedBox(
                          height: 30,
                          color: base,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: base,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _skeletonLine({
    required double width,
    required double height,
    required Color color,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _skeletonRoundedBox({
    required double height,
    required Color color,
  }) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class ImageCarousel extends StatelessWidget {
  final List<ImageProvider> images;
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const ImageCarousel({
    super.key,
    required this.images,
    this.width = 200,
    this.height = 200,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) {
      return const SizedBox();
    }

    return Container(
      width: width,
      height: height,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.primary),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          PageView.builder(
            itemCount: images.length,
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: borderRadius ?? BorderRadius.zero,
                child: Image(
                  image: images[index],
                  fit: BoxFit.cover,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
