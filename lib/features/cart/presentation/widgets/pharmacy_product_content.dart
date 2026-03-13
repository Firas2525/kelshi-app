import 'package:flutter/material.dart';
import 'package:super_app/features/cart/presentation/widgets/pharmacy_product_quantity_widget.dart';

import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/cart_model.dart';

class PharmacyProductContent extends StatelessWidget {
  const PharmacyProductContent({super.key, required this.product});

  final CartItem product;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            product.options.images.isEmpty
                ? Container(
                    height: 65,
                    width: 65,
                    color: Colors.grey[300],
                    child:NetworkImageWithFallback(
                      defaultImg: ImgAsset.pharmacyDefaultImage,
                      imageUrl:"",
                  ))
                : Container(
                    height: 65,
                    width: 65,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                            image:
                                NetworkImage(product.options.images[0]))),
                  ),
            SizedBox(
              width: 20,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isLight ? Colors.black : Colors.white),
                ),
                Text(
                  S.of(context).IndividualPrice,
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: isLight
                          ? Colors.black.withOpacity(0.6)
                          : Colors.white.withOpacity(0.6)),
                ),
                Text(
                  "${product.price}",
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary),
                ),
              ],
            ),
            SizedBox(
              width: 10,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "",
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.white),
                ),
                Text(
                  S.of(context).TotalPrice,
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: isLight
                          ? Colors.black.withOpacity(0.6)
                          : Colors.white.withOpacity(0.6)),
                ),
                Text(
                  "${product.subtotal}",
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary),
                ),
              ],
            ),
          ],
        ),
        PharmacyProductQuantityWidget(product: product)
      ],
    );
  }
}
