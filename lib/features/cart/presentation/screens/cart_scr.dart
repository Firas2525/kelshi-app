import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/features/cart/presentation/controller/cart_bloc.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/utils/enums.dart';
import '../../../../generated/l10n.dart';
import '../widgets/cart_button.dart';
import '../widgets/empty_cart.dart';
import '../widgets/pharmacy_product.dart';

class CartScr extends StatefulWidget {
  const CartScr({super.key});

  @override
  State<CartScr> createState() => _CartScrState();
}

class _CartScrState extends State<CartScr> {
  @override
  void initState() {
    context.read<CartBloc>().add(GetCartItemsEvent());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {


    return GWidgetAppBar(
        title: S.of(context).YourCart,
        widget: BlocBuilder<CartBloc, CartState>(builder: (context, state) {
          if (state.cartState == RequestState.loaded) {
            return state.cartContent.cartItems.isEmpty
                ? EmptyCart()
                : ListView.separated(
                    itemCount: state.cartContent.cartItems.length + 1,
                    separatorBuilder: (context, index) => SizedBox(
                      height: 10,
                    ),
                    itemBuilder: (context, index) {
                      return index == state.cartContent.cartItems.length
                          ? CartButton(
                        cart: state.cartContent,
                      )
                          : PharmacyProduct(
                              product: state.cartContent.cartItems[index],
                            );
                    },
                  );
          } else if (state.cartState == RequestState.loading) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            );
          } else {
            return SizedBox();
          }
        }));
  }
}
