import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';

import '../../data/models/filters_model/filters_model.dart';
import '../repository/base_filters_repo.dart';

class GetMaxDistanceUc extends BaseUseCase<int, GetMaxDistanceParameters> {
  final BaseFiltersRepo baseFiltersRepo;

  GetMaxDistanceUc(this.baseFiltersRepo);

  @override
  Future<Either<Failure, int>> call(GetMaxDistanceParameters parameters) async {
    return baseFiltersRepo.getMaxDistance(parameters);
  }
}

class GetMaxDistanceParameters extends Equatable {
  final String type;

  const GetMaxDistanceParameters({
    required this.type,
  });

  Map<String, String> toMap() {
    Map<String, String> filters = {"type": type};
    return filters;
  }

  @override
  List<Object?> get props => [type];
}
