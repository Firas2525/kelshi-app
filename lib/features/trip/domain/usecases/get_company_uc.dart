import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/trip/data/models/company_model.dart';
import 'package:super_app/features/trip/data/models/company_model.dart';
import '../../data/models/booking_model.dart';
import '../../data/models/trip_model.dart';
import '../repository/base_trips_repo.dart';

class GetCompanyUc extends BaseUseCase<CompanyModel, GetCompanyParameters> {
  final BaseTripsRepo baseProfileRepo;
  GetCompanyUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, CompanyModel>> call(
      GetCompanyParameters parameters) async {
    return await baseProfileRepo.getCompany(parameters);
  }
}


class GetCompanyParameters {
  int companyId;  String date;

  GetCompanyParameters(
      {
        required this.companyId,  required this.date});

}