import 'dart:convert';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cart/domain/usecases/add_cart_item_uc.dart';
import 'package:super_app/features/cart/domain/usecases/cart_checkout_uc.dart';
import 'package:super_app/features/cart/domain/usecases/change_quantity_uc.dart';
import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../models/cart_model.dart';

abstract class BaseCartRemoteDataSource {
  Future<CartModel> getCartItems(NoParameters parameters);

  Future<void> addCartItem(AddCartItemParameters parameters);

  Future<void> cartCheckout(CartCheckoutParameters parameters);

  Future<void> changeQuantity(ChangeQuantityParameters parameters);
}

class CartRemoteDataSource extends BaseCartRemoteDataSource {

  @override
  Future<CartModel> getCartItems(NoParameters parameters) async {

    print("**************");
    print("get cart items");
    print("**************");
    print("**************");

    try {
      final String response = await NetworkHttp(
        api: AppApi.getCartItems,
        isAuth: true,
      ).getData();
      final decoded = jsonDecode(response);
      CartModel cartData = CartModel.fromJson(decoded['data']);
      print(decoded['data']);
      return cartData;
    } catch (e, stacktrace) {

      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())['message']),
        );
      }
    }
  }

  @override
  Future<void> addCartItem(AddCartItemParameters parameters) async {
    print("**************");
    print("add cart item");
    print("**************");
    print("**************");
    try {
      final String response = await NetworkHttp(
              api: AppApi.addCartItem, isAuth: true, map: parameters.toFileds())
          .postMultiData();

      final decoded = jsonDecode(response);
      /* CartModel products = (decoded['data']['cart_items'] as List)
          .map((e) => Product.fromJson(e))
          .toList();*/
      print(decoded);
    }catch (e, stacktrace) {

      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())['message']),
        );
      }
    }
  }

  @override
  Future<void> changeQuantity(ChangeQuantityParameters parameters) async {
    print("**************");
    print("change quantity cart items");
    print("**************");
    print("**************");
    try {
      final String response = parameters.increase
          ? await NetworkHttp(
                  api: AppApi.increaseItem,
                  isAuth: true,
                  map: parameters.toFileds())
              .postMultiData()
          : parameters.currentQty == "1"
              ? await NetworkHttp(
                      api: AppApi.removeItem,
                      isAuth: true,
                      map: parameters.toRemoveFileds())
                  .postMultiData()
              : await NetworkHttp(
                      api: AppApi.decreaseItem,
                      isAuth: true,
                      map: parameters.toFileds())
                  .postMultiData();

      final decoded = jsonDecode(response);
    } catch (e, stacktrace) {

      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())['message']),
        );
      }
    }
  }

  @override
  Future<void> cartCheckout(CartCheckoutParameters parameters) async {
    print("**************");
    print("cart check out");
    print("**************");
    print("**************");
    try {
      List<Map<String, dynamic>>? images = [];
      for (int i = 0; i < parameters.images.length; i++) {
        images.add({
          "key": "cart_images[$i][prescription_image]",
          "url": parameters.images[i]['imageFile']
        });
      }
      final String response = await NetworkHttp(
              api: AppApi.cartCheckout,
              isAuth: true,
              map: parameters.toFields(),
              images: images)
          .postMultiData();
    } catch (e, stacktrace) {

      if (e is ServerException) rethrow;
      try {
        final errorJson = jsonDecode(e.toString());

        throw ServerException(ErrorMessageModel.fromJson(errorJson));
      } catch (_) {
        throw ServerException(
          ErrorMessageModel(statusMessage: jsonDecode(e.toString())['message']),
        );
      }
    }
  }

}
