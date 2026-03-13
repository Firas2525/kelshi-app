import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cart/data/datasource/cart_remote_data_source.dart';
import 'package:super_app/features/cart/data/models/cart_model.dart';
import 'package:super_app/features/cart/domain/usecases/cart_checkout_uc.dart';
import 'package:super_app/features/cart/domain/usecases/change_quantity_uc.dart';
import '../../../../core/network/error/exception.dart';
import '../../domain/repository/base_cart_repo.dart';
import '../../domain/usecases/add_cart_item_uc.dart';

class CartRepo extends BaseCartRepo {
  final BaseCartRemoteDataSource baseCartRemoteDataSource;

  CartRepo(this.baseCartRemoteDataSource);

  @override
  Future<Either<Failure, CartModel>> getCartItems(
      NoParameters parameters) async {
    try {
      final result =
          await baseCartRemoteDataSource.getCartItems(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> addCartItem(
      AddCartItemParameters parameters) async {
    try {
      final result = await baseCartRemoteDataSource.addCartItem(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> cartCheckout(
      CartCheckoutParameters parameters) async {
    try {
      final result = await baseCartRemoteDataSource.cartCheckout(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> changeQuantity(
      ChangeQuantityParameters parameters) async {
    try {
      final result = await baseCartRemoteDataSource.changeQuantity(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
