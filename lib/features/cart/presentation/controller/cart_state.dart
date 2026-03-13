part of 'cart_bloc.dart';

class CartState extends Equatable {
  final RequestState cartState;
  final RequestState changeQtyState;
  final CartModel cartContent;

  const CartState({
    this.cartState = RequestState.loaded,    this.changeQtyState = RequestState.loaded,
    this.cartContent = const CartModel(cartItems: [],
        subTotal: 0, tax: 0, total: 0, taxRate: 0, deliveryCharge: 0),
  });

  CartState copyWith({RequestState? cartState, CartModel? cartContent,RequestState? changeQtyState }) {
    return CartState(
      cartContent: cartContent ?? this.cartContent,
      cartState: cartState ?? this.cartState,
      changeQtyState: changeQtyState ?? this.changeQtyState,
    );
  }

  @override
  List<Object> get props => [cartState, cartContent,changeQtyState];
}
