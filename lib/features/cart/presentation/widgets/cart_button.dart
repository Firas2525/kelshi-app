import 'package:flutter/material.dart';
import 'package:super_app/features/cart/presentation/screens/delivery_info_scr.dart';

import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/cart_model.dart';

class CartButton extends StatelessWidget {
  const CartButton({super.key, required this.cart});
  final CartModel cart;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: GWidgetButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => DeliveryInfScr(
              cart: cart,
            ),
          ));
        },
        text: S.of(context).Next,
        raduis: 85,
      ),
    );
  }
}
