import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';

import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/utils/assets_manager.dart';
import '../screens/cars_detail_scr.dart';

class CarsWidgetCard extends StatelessWidget {
  const CarsWidgetCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.priceText,
    required this.metaText,
    this.isFavorite = false,
    this.onToggleFavorite,
    this.hideFav = false,
    this.width = 220,
  });

  final String imageUrl;
  final String title;
  final String priceText;
  final String metaText;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;
  final bool hideFav;
  final double width;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    final cardRadius = 14.0;

    return InkWell(
      onTap: () async {
        await Navigator.pushNamed(context, CarsDetailScr.route);
      },
      borderRadius: BorderRadius.circular(cardRadius),
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: isLight ? Colors.white : Colors.white12,
          borderRadius: BorderRadius.circular(cardRadius),
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.black.withValues(alpha: 0.06),
          //     blurRadius: 10,
          //     offset: const Offset(0, 4),
          //   ),
          // ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with heart icon
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: NetworkImageWithFallback(
                    imageUrl:
                    imageUrl,
                    fit: BoxFit.cover,      defaultImg: ImgAsset.carDefaultImage,
                  ),
                ),
                if (!hideFav)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: InkWell(
                      onTap: onToggleFavorite,
                      customBorder: const CircleBorder(),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.45),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            // Texts
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppFontStyle(
                              fontWeight: FontWeight.w500, fontSize: 18)
                          .getFontStyle()),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(priceText,
                          style: AppFontStyle(
                                  fontWeight: FontWeight.w800,
                                  color: Colors.lightBlue)
                              .getFontStyle()),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(metaText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppFontStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey[400])
                          .getFontStyle()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
