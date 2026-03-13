import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cart/domain/repository/base_cart_repo.dart';

class CartCheckoutUc extends BaseUseCase<void, CartCheckoutParameters> {
  final BaseCartRepo baseCartRepo;

  CartCheckoutUc(this.baseCartRepo);

  @override
  Future<Either<Failure, void>> call(CartCheckoutParameters parameters) async {
    return await baseCartRepo.cartCheckout(parameters);
  }
}

class CartCheckoutParameters {
  String billingAddressName;
  String billingAddressEmail;
  String billingAddressStreet;
  String lat;
  String lng;
  List images;

  CartCheckoutParameters(
      {required this.lng,
      required this.lat,
      required this.billingAddressEmail,
      required this.images,
      required this.billingAddressStreet,
      required this.billingAddressName});

  Map<String, String> toFields() {
    Map<String, String> fields = {
      'billingAddress[name]': billingAddressName,
      'billingAddress[email]': billingAddressEmail,
      'billingAddress[street]': billingAddressStreet,
      'lat': lat,
      'lng': lng,
    };
    for (int i = 0; i < images.length; i++) {
      fields.addAll({"cart_images[$i][rowId]": images[i]['rowId']});
    }
    return fields;
  }
}
