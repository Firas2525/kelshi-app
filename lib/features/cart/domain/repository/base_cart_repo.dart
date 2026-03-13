import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cart/domain/usecases/add_cart_item_uc.dart';
import 'package:super_app/features/cart/domain/usecases/cart_checkout_uc.dart';
import 'package:super_app/features/cart/domain/usecases/change_quantity_uc.dart';
import '../../../../core/network/error/failure.dart';
import '../../data/models/cart_model.dart';

abstract class BaseCartRepo {
  Future<Either<Failure, CartModel>> getCartItems(NoParameters parameters);
  Future<Either<Failure, void>> addCartItem(AddCartItemParameters parameters);
  Future<Either<Failure, void>> changeQuantity(ChangeQuantityParameters parameters);
  Future<Either<Failure, void>> cartCheckout(CartCheckoutParameters parameters);
}
