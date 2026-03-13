import 'package:flutter/material.dart';
import 'package:super_app/features/cart/data/models/cart_model.dart';
import '../../../../configs/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../../../healthcare/presentation/screens/clinic_info_scr.dart';

class PriceDetailsWidget extends StatelessWidget {
  const PriceDetailsWidget({super.key, required this.cart});

  final CartModel cart;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(
            height: 5,
          ),
          Divider(
            color: borderPharColor.withOpacity(0.5),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                S.of(context).productsPrice,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isLight
                        ? Colors.black.withOpacity(0.6)
                        : Colors.white.withOpacity(0.6)),
              ),
              Text(
                "\$${cart.subTotal}",
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                S.of(context).Taxes,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isLight
                        ? Colors.black.withOpacity(0.6)
                        : Colors.white.withOpacity(0.6)),
              ),
              Text(
                "\$${cart.tax}",
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                S.of(context).DeliveryCost,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isLight
                        ? Colors.black.withOpacity(0.6)
                        : Colors.white.withOpacity(0.6)),
              ),
              Text(
                "\$${cart.deliveryCharge}",
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                S.of(context).TotalPrice,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isLight ? Colors.black : Colors.white),
              ),
              Text(
                "\$${cart.total}",
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary),
              ),
            ],
          ),
        ]));
  }
}
