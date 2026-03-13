import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/profile/data/models/currency_model.dart';
import 'package:super_app/features/profile/data/models/profile_model/profile_model.dart';
import 'package:super_app/features/profile/domain/usecases/change_pass_uc.dart';
import 'package:super_app/features/profile/domain/usecases/send_help_uc.dart';
import 'package:super_app/features/profile/domain/usecases/update_user_uc.dart';

import '../../../../core/network/error/failure.dart';
import '../usecases/save_leads_uc.dart';

abstract class BaseProfileRepo {
  //parametrs
  //return
  //left == fail // right == success
  Future<Either<Failure, ProfileModel>> getCurrentUser(NoParameters parameters);
  Future<Either<Failure, ProfileModel>> updateUser(
      UpdateUserParameters parameters);
  Future<Either<Failure, void>> changePass(ChangePassParameters parameters);
  Future<Either<Failure, void>> sendHelp(SendHelpParameters parameters);
  Future<Either<Failure, void>> saveLeads(SaveLeadsParameters parameters);
  Future<Either<Failure, List<CurrencyModel>>> getCurList(
      NoParameters parameters);
}
