import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cart/domain/repository/base_cart_repo.dart';

class AddCartItemUc extends BaseUseCase<void, AddCartItemParameters> {
  final BaseCartRepo baseCartRepo;

  AddCartItemUc(this.baseCartRepo);

  @override
  Future<Either<Failure, void>> call(AddCartItemParameters parameters) async {
    return await baseCartRepo.addCartItem(parameters);
  }
}

class AddCartItemParameters {
  int productId;
  int variantId;
  int qty;

  AddCartItemParameters(
      {required this.productId,
      required this.qty,
      required this.variantId});

  Map<String, String> toFileds() => {
        'product_id': "$productId",
        'variant_id': "$variantId",
        'qty': "$qty",
      };
}
