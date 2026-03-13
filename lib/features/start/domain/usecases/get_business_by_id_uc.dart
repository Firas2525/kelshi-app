import 'package:either_dart/either.dart';
import 'package:super_app/features/start/data/models/app_category_model.dart';
import 'package:super_app/features/start/data/models/app_category_model.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/start_model.dart';
import '../repository/base_start_repo.dart';

class GetBusinessByIdUc extends BaseUseCase<AppCategoryModel, GetBusinessByIdParameters> {
  final BaseStartRepo baseStartRepo;

  GetBusinessByIdUc(this.baseStartRepo);

  @override
  Future<Either<Failure, AppCategoryModel>> call(GetBusinessByIdParameters parameters) async {
    return await baseStartRepo.getBusinessById(parameters);
  }
}

class GetBusinessByIdParameters{
  final String id;
  final String type;

  GetBusinessByIdParameters({required this.id, required this.type});

  }