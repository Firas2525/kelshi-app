import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/user/presentation/screens/login_scr.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_locale.dart';
import '../../../../../core/general_widgets/g_widget_networkimage.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../cart/domain/usecases/add_cart_item_uc.dart';
import '../../../../cart/presentation/controller/cart_bloc.dart';
import '../../../data/models/product_model.dart';
import '../../screens/product_info_scr.dart';

class ProductsListView extends StatelessWidget {
  const ProductsListView({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    final localeController =
    LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;
    final isLight = ThemeControllerProvider.of(context).isLight;
    return SizedBox(
      height: 180,
      child: products.isNotEmpty?
      ListView.separated(
        itemCount: products.length,
        separatorBuilder: (context, index) => SizedBox(
          width: 10,
        ),
        padding: EdgeInsets.only(left: 20, right: 20),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) {
                      return ProductInfoScr(product: products[index]);
                    },
                  ));
                },
                child: Container(
                  width: 118,
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                          width: 0.5, color: borderPharColor.withOpacity(0.5))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      products[index].images.isNotEmpty
                          ? Container(width: 500,
                            child: NetworkImageWithFallback(
                              imageUrl:
                                products[index].images[0],
                                height: 110,
                                fit: BoxFit.fill,

                                defaultImg: ImgAsset.pharmacyDefaultImage,
                              ),
                          )
                          : Container(
                              decoration: BoxDecoration(

                                borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(5),
                                    topLeft: Radius.circular(5)),
                              ),
                              width: MediaQuery.of(context).size.width,
                              height: 110,
                              child:const NetworkImageWithFallback(
                                imageUrl:"",

                                defaultImg: ImgAsset.pharmacyDefaultImage,
                              )
                            ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 5),
                            Text(
                              products[index].name,
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  color: isLight ? Colors.black : Colors.white),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              products[index].variants[0].price,
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.primary),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),/*
              Positioned(
                      right: langCode == 'ar'?null:10,  left: langCode == 'ar'?10:null,
                      bottom: 10,
                      child: GestureDetector(
                        onTap: () {
                          App.userModel.token != null
                              ?context.read<CartBloc>().add(AddCartItemEvent(
                              AddCartItemParameters(
                                  productId: products[index].id,
                                  qty: 1,
                                  variantId: products[index].variants[0].id))):
                          Navigator.pushNamed(context, LoginScr.route);
                        },
                        child: Image.asset(
                          ImgAsset.ButtonAddIcon,
                          height: 20,
                          width: 20,
                        ),
                      ))*/

            ],
          );
        },
      ):
      Center(child: Text(
        S.of(context).noItems,
        style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: isLight ? Colors.black : Colors.white),
      ),),
    );
  }
}
