import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cart/domain/repository/base_cart_repo.dart';

class ChangeQuantityUc extends BaseUseCase<void, ChangeQuantityParameters> {
  final BaseCartRepo baseCartRepo;

  ChangeQuantityUc(this.baseCartRepo);

  @override
  Future<Either<Failure, void>> call(ChangeQuantityParameters parameters) async {
    return await baseCartRepo.changeQuantity(parameters);
  }
}

class ChangeQuantityParameters {
  bool increase;
  int productId;
  int variantId;
  int qty;
  String currentQty;
  ChangeQuantityParameters(
      {required this.productId,
        required this.increase,
        required this.qty,  required this.currentQty,
        required this.variantId});

  Map<String, String> toFileds() => {
    'product_id': "$productId",
    'variant_id': "$variantId",
    'qty': "$qty",
  };

  Map<String, String> toRemoveFileds() => {
    'product_id': "$productId",
    'variant_id': "$variantId",
  };
}
