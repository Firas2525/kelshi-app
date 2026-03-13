import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/profile/data/models/currency_model.dart';

import '../../../../core/network/error/failure.dart';
import '../repository/base_profile_repo.dart';

class GetCurListUc extends BaseUseCase<List<CurrencyModel>, NoParameters> {
  final BaseProfileRepo baseProfileRepo;
  GetCurListUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, List<CurrencyModel>>> call(
      NoParameters parameters) async {
    return await baseProfileRepo.getCurList(parameters);
  }
}
