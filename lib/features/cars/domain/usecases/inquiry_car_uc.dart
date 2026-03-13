import 'package:either_dart/either.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_cars_repo.dart';

class InquiryCarUc extends BaseUseCase<void, InquiryCarParameters> {
  final BaseCarsRepo baseCarsRepo;

  InquiryCarUc(this.baseCarsRepo);

  @override
  Future<Either<Failure, void>> call(InquiryCarParameters parameters) async {
    return await baseCarsRepo.inquiryCar(parameters);
  }
}

class InquiryCarParameters {
  final int carID;

  Map<String, String> toParams() => {'car_id': carID.toString()};

  InquiryCarParameters({required this.carID});
}
