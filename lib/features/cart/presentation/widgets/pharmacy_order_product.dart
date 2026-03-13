import 'package:flutter/material.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/cart_model.dart';
class PharmacyOrderProduct extends StatelessWidget {
  const PharmacyOrderProduct({super.key, required this.product});

  final CartItem product;

  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Container(
        height: 80,
        padding: EdgeInsets.all(0.5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(colors: [
             isLight?Colors.black: Colors.white,
              Color(0xff999999).withOpacity(0.5),
            ])),
        child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white.withOpacity(0.15)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        product.options.images.isEmpty
                            ? SizedBox(
                          height: 65,
                          width: 65,
                          child:NetworkImageWithFallback(
                            imageUrl:"",
                            defaultImg: ImgAsset.pharmacyDefaultImage,   )
                        )
                            : Container(
                          height: 65,
                          width: 65,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                  image: NetworkImage(
                                      product.options.images[0]))),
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
                                  color:isLight?Colors.black: Colors.white),
                            ),
                            Text(
                              S.of(context).TotalPrice,
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  color:isLight?Colors.black.withOpacity(0.6): Colors.white.withOpacity(0.6)),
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
                        SizedBox(
                          width: 10,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }
}