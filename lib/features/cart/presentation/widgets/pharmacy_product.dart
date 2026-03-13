import 'package:flutter/material.dart';
import 'package:super_app/features/cart/presentation/widgets/pharmacy_product_content.dart';
import '../../../../configs/app_colors.dart';
import '../../data/models/cart_model.dart';

class PharmacyProduct extends StatelessWidget {
  const PharmacyProduct({super.key, required this.product});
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
           isLight?Colors.black:   Colors.white,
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
                child: PharmacyProductContent(product: product),
              ),
            )),
      ),
    );
  }
}
