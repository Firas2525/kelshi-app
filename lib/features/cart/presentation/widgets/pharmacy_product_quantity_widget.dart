import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/cart/data/models/cart_model.dart';

import '../../../../configs/app_colors.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../core/utils/enums.dart';
import '../../../../generated/l10n.dart';
import '../../domain/usecases/change_quantity_uc.dart';
import '../controller/cart_bloc.dart';

class PharmacyProductQuantityWidget extends StatefulWidget {
  const PharmacyProductQuantityWidget({super.key, required this.product});

  final CartItem product;

  @override
  State<PharmacyProductQuantityWidget> createState() =>
      _PharmacyProductQuantityWidgetState();
}

class _PharmacyProductQuantityWidgetState
    extends State<PharmacyProductQuantityWidget> {
  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: 25,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(78),
          border: Border.all(color: isLight?Colors.black.withOpacity(0.5):Colors.white.withOpacity(0.5)),
          color: isLight?Colors.black.withOpacity(0.15):Colors.white.withOpacity(0.15)),
      child: BlocBuilder<CartBloc, CartState>(builder: (context, state) {
        if (state.changeQtyState == RequestState.loading) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text( S.of(context).loading,style: TextStyle(color: isLight?Colors.black:Colors.white),),
            ],
          );
        } else {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  context.read<CartBloc>().add(ChangeQuantityEvent(
                      ChangeQuantityParameters(
                          productId: widget.product.options.productId,
                          increase: false,
                          qty: 1,
                          variantId: widget.product.id,
                          currentQty: context
                              .read<CartBloc>()
                              .state
                              .cartContent
                              .cartItems
                              .where((element) => element.id == widget.product.id)
                              .first
                              .qty
                      )));
                },
                child: Image.asset(
                  ImgAsset.ButtonMinisIcon,
                  height: 15,
                  width: 15,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                context
                    .read<CartBloc>()
                    .state
                    .cartContent
                    .cartItems
                    .where((element) => element.id == widget.product.id)
                    .toList()
                    .isNotEmpty
                    ? context
                    .read<CartBloc>()
                    .state
                    .cartContent
                    .cartItems
                    .where((element) => element.id == widget.product.id)
                    .first
                    .qty
                    : "0",
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: isLight?Colors.black:Colors.white),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  context.read<CartBloc>().add(ChangeQuantityEvent(
                      ChangeQuantityParameters(
                          productId: widget.product.options.productId,
                          increase: true,
                          qty: 1,
                          variantId: widget.product.id, currentQty: context
                          .read<CartBloc>()
                          .state
                          .cartContent
                          .cartItems
                          .where((element) => element.id == widget.product.id)
                          .first
                          .qty)));
                },
                child: Image.asset(
                  ImgAsset.ButtonAddIcon,
                  height: 15,
                  width: 15,
                ),
              ),
            ],
          );
        }
      }),
    );
  }
}
