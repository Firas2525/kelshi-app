import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/cart/data/models/cart_model.dart';
import 'package:super_app/features/cart/domain/usecases/cart_checkout_uc.dart';
import 'package:super_app/features/cart/domain/usecases/change_quantity_uc.dart';
import 'package:super_app/features/cart/domain/usecases/get_cart_items.dart';
import '../../../../app.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/utils/enums.dart';
import '../../domain/usecases/add_cart_item_uc.dart';

part 'cart_event.dart';

part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCartItemsUc getCartItemsUc;
  final AddCartItemUc addCartItemsUc;
  final ChangeQuantityUc changeQuantityUc;
  final CartCheckoutUc cartCheckoutUc;

  CartBloc(this.getCartItemsUc, this.addCartItemsUc, this.changeQuantityUc,
      this.cartCheckoutUc)
      : super(CartState()) {
    on<GetCartItemsEvent>(_getCartItems);
    on<AddCartItemEvent>(_addCartItem);
    on<ChangeQuantityEvent>(_changeQuantity);
    on<CartCheckoutEvent>(_cartCheckout);
    on<GetCartItemsAfterAddEvent>(_getCartAfterAdd);
  }



  FutureOr<void> _getCartAfterAdd(
      GetCartItemsAfterAddEvent event, Emitter<CartState> emit) async {
    emit(state.copyWith(changeQtyState: RequestState.loading));
    final result = await getCartItemsUc.call(NoParameters());
    result.fold((l) => emit(state.copyWith(cartState: RequestState.error,changeQtyState: RequestState.error)),
        (r) {
      CartModel cartContent = r;
      print(cartContent.cartItems);
      emit(state.copyWith(
        cartState: RequestState.loaded,
        changeQtyState: RequestState.loaded,
        cartContent: cartContent,
      ));
    });
  }

  FutureOr<void> _getCartItems(
      GetCartItemsEvent event, Emitter<CartState> emit) async {
    emit(state.copyWith(cartState: RequestState.loading));
    final result = await getCartItemsUc.call(NoParameters());
    result.fold((l) => emit(state.copyWith(cartState: RequestState.error)),
        (r) {
      CartModel cartContent = r;
      print(cartContent.cartItems);
      emit(state.copyWith(
        cartState: RequestState.loaded,
        cartContent: cartContent,
      ));
    });
  }

  FutureOr<void> _cartCheckout(
      CartCheckoutEvent event, Emitter<CartState> emit) async {
    emit(state.copyWith(cartState: RequestState.loading));
    final result = await cartCheckoutUc.call(event.cartCheckoutParameters);
    print(result);
    result.fold((l) {
      print(l);
      emit(state.copyWith(cartState: RequestState.error));
    }, (r) {

      App.snackBar(body: 'product ordered successfully', isSucess: true);

      App.scaffoldMessengerKey.currentContext?.read<CartBloc>().add(GetCartItemsEvent());
      emit(state.copyWith(cartState: RequestState.loaded));
    });
  }

  FutureOr<void> _addCartItem(
      AddCartItemEvent event, Emitter<CartState> emit) async {
    emit(state.copyWith(cartState: RequestState.loading));
    final result = await addCartItemsUc.call(event.addCartItemParameters);
    print(result);
    result.fold((l) {
      print(l);
      emit(state.copyWith(cartState: RequestState.error));
    }, (r) {
      App.snackBar(body: 'quantity added successfully', isSucess: true);
      App.scaffoldMessengerKey.currentContext?.read<CartBloc>().add(GetCartItemsEvent());
      emit(state.copyWith(cartState: RequestState.loaded));
    });
  }

  FutureOr<void> _changeQuantity(
    ChangeQuantityEvent event,
    Emitter<CartState> emit,
  ) async {
    emit(state.copyWith(changeQtyState: RequestState.loading));

    final result = await changeQuantityUc.call(event.changeQuantityParameters);

    if (result.isLeft) {
      emit(state.copyWith(changeQtyState: RequestState.error));
    } else {
      emit(state.copyWith(changeQtyState: RequestState.loaded));
      await _getCartAfterAdd(GetCartItemsAfterAddEvent(), emit);
    }
  }
}
