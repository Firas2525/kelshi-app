part of 'cart_bloc.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}


class GetCartItemsEvent extends CartEvent {

  const GetCartItemsEvent();

  @override
  List<Object> get props => [];
}

class GetCartItemsAfterAddEvent extends CartEvent {

  const GetCartItemsAfterAddEvent();

  @override
  List<Object> get props => [];
}

class AddCartItemEvent extends CartEvent {
  final AddCartItemParameters addCartItemParameters;
  const AddCartItemEvent(this.addCartItemParameters);

  @override
  List<Object> get props => [addCartItemParameters];
}

class ChangeQuantityEvent extends CartEvent {
  final ChangeQuantityParameters changeQuantityParameters;
  const ChangeQuantityEvent(this.changeQuantityParameters);

  @override
  List<Object> get props => [changeQuantityParameters];

}

class CartCheckoutEvent extends CartEvent {
  final CartCheckoutParameters cartCheckoutParameters;
  const CartCheckoutEvent(this.cartCheckoutParameters);

  @override
  List<Object> get props => [cartCheckoutParameters];
}



