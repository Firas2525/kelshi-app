import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/cart/domain/usecases/add_cart_item_uc.dart';
import 'package:super_app/features/cart/domain/usecases/change_quantity_uc.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../core/utils/enums.dart';
import '../../../../../generated/l10n.dart';
import '../../../../cart/presentation/controller/cart_bloc.dart';
import '../../../../user/presentation/screens/login_scr.dart';
import '../../../data/models/product_model.dart';

class QuantityAndAddWidget extends StatefulWidget {
  const QuantityAndAddWidget({
    super.key,
    required this.product,
    required this.quantity,
    required this.functionAdd,
    required this.functionMinis,
  });

  final int quantity;
  final Function functionMinis;
  final Function functionAdd;
  final Product product;

  @override
  State<QuantityAndAddWidget> createState() => _QuantityAndAddWidgetState();
}

class _QuantityAndAddWidgetState extends State<QuantityAndAddWidget> {
  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      children: [
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  S.of(context).RequiredQuantity,
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isLight?Colors.black: Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  height: 36,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(78),
                      border: Border.all(color: isLight?Colors.black.withOpacity(0.5):Colors.white.withOpacity(0.5)),
                      color: isLight?Colors.black.withOpacity(0.15):Colors.white.withOpacity(0.15)),
                  child: BlocBuilder<CartBloc, CartState>(
                      builder: (context, state) {
                        if (state.cartState == RequestState.loading)  {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(S.of(context).loading,style: TextStyle(color: isLight?Colors.black:Colors.white),),
                        ],
                      );
                    }
                     else{
                        return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                        GestureDetector(
                        onTap: () {
                        widget.functionMinis();
                        },
                        child: Image.asset(
                        ImgAsset.ButtonMinisIcon,
                        height: 23.5,
                        width: 23.5,
                        ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                        "${widget.quantity}",
                        style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w400,
                        color: isLight?Colors.black:Colors.white),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                        onTap: () {
                        widget.functionAdd();
                        },
                        child: Image.asset(
                        ImgAsset.ButtonAddIcon,
                        height: 23.5,
                        width: 23.5,
                        ),
                        ),
                        ],
                        );
                        }
                  }),
                ),
              ],
            )),
        SizedBox(
          height: 30,
        ),
        Padding(
          padding: 
          
          EdgeInsets.symmetric(horizontal: 20),

          child: GWidgetButton(
            backgroundColor: AppColors.primary,
            onPressed: () {
              App.userModel.token != null
                  ?
              context.read<CartBloc>().add(AddCartItemEvent(
                  AddCartItemParameters(
                      productId: widget.product.id,
                      qty: widget.quantity,
                      variantId: widget.product.variants[0].id)))
                  :
              Navigator.pushNamed(context, LoginScr.route);

            },
            text: S.of(context).Add,
            raduis: 85,
            width: 500,
          ),
        ),
        SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
