import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../configs/app_locale.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../cart/presentation/controller/cart_bloc.dart';
import '../../../../cart/presentation/screens/cart_scr.dart';
import '../../../../user/presentation/screens/login_scr.dart';
import '../../../data/models/product_model.dart';
import '../../screens/pharmacy_info_scr.dart';
import '../images_slider.dart';

class ProductDetailsWidget extends StatelessWidget {
  const ProductDetailsWidget({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
            height: 256,
            child: Stack(
              children: [
                ImagesSlider(
                  images: product.images,isPharmacy: true,
                ),
               /* Positioned(
                  top: 40,
                  right: langCode == "ar" ? null : 15,
                  left: langCode == "ar" ? 15 : null,
                  child: GestureDetector(
                    onTap: () {
                      App.userModel.token != null
                          ? Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) {
                                return CartScr();
                              },
                            ))
                          : Navigator.pushNamed(context, LoginScr.route);
                    },
                    child: BlocBuilder<CartBloc, CartState>(
                      builder: (context, state) {
                        return Stack(
                          children: [
                            Container(
                              margin: EdgeInsets.only(
                                  right: langCode == "ar" ? 0 : 5,
                                  left: langCode == "ar" ? 5 : 0),
                              child: CircleAvatar(
                                radius: 20,
                                backgroundColor:
                                    AppColors.primary.withOpacity(0.2),
                                child: Image.asset(
                                  ImgAsset.cartIcon,
                                  color: Colors.black,
                                  width: 25,
                                  height: 25,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: CircleAvatar(
                                radius: 9,
                                backgroundColor: AppColors.primary,
                                child: Center(
                                  child: Text(
                                    "${state.cartContent.cartItems.length}",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 8),
                                  ),
                                ),
                              ),
                            )
                          ],
                        );
                      },
                    ),
                  ),
                )*/
              ],
            )),
        SizedBox(
          height: 30,
        ),


        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child:  Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
    AnimatedSize(
    duration: Duration(milliseconds: 200),
    curve: Curves.easeInOut,
    child: InkWell(

    child: Text(

    product.name,
    style: TextStyle(
    fontSize: 18, fontWeight: FontWeight.w400, color: isLight?Colors.black:Colors.white),
    overflow: TextOverflow.visible,
    maxLines:  null ,
    ),
    ),
    ),

    ],
          )
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(product.variants.first.price,
              style: AppFontStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: AppColors.primary)
                  .getFontStyle()),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: borderPharColor.withOpacity(0.5),
            )),
      ],
    );
  }
}
