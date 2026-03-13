import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';

import '../../data/models/filters_model/filters_model.dart';
import '../repository/base_filters_repo.dart';

class GetFiltersUc extends BaseUseCase<FiltersModel, NoParameters> {
  final BaseFiltersRepo baseFiltersRepo;

  GetFiltersUc(this.baseFiltersRepo);

  @override
  Future<Either<Failure, FiltersModel>> call(NoParameters parameters) async {
    return baseFiltersRepo.getFilters(parameters);
  }
}
