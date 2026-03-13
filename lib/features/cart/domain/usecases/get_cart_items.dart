import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cart/domain/repository/base_cart_repo.dart';
import '../../data/models/cart_model.dart';

class GetCartItemsUc extends BaseUseCase<CartModel, NoParameters> {
  final BaseCartRepo baseCartRepo;

  GetCartItemsUc(this.baseCartRepo);

  @override
  Future<Either<Failure, CartModel>> call(
      NoParameters parameters) async {
    return await baseCartRepo.getCartItems(parameters);
  }
}
