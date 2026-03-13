import 'package:either_dart/either.dart';
import 'package:intl/intl.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../repository/base_home_serv_repo.dart';

class GetHomeServicesUc extends BaseUseCase<(List<GModelService>, bool),
    GetHomeServicesParameters> {
  final BaseHomeServRepo baseHomeServRepo;

  GetHomeServicesUc(this.baseHomeServRepo);

  @override
  Future<Either<Failure, (List<GModelService>, bool)>> call(
      GetHomeServicesParameters parameters) async {
    return await baseHomeServRepo.getServices(parameters);
  }
}

class GetHomeServicesParameters {
  final int? typeID;
  final String? minPrice;
  final String? maxPrice;
  final DateTime? date;
  final int? rating;
  final String? keyword;
  final int? cityID;
  final int page;

  GetHomeServicesParameters(
      {this.typeID,
      this.minPrice,
      this.maxPrice,
      this.date,
      this.rating,
      this.keyword,
      this.cityID,
      required this.page});

  Map<String, String> toParams() {
    Map<String, String> params = {'page': page.toString()};
    if (typeID != null) {
      params['type_id'] = typeID.toString();
    }
    if (minPrice != null) {
      params['min_price'] = minPrice.toString();
    }
    if (maxPrice != null) {
      params['max_price'] = maxPrice.toString();
    }
    if (date != null) {
      params['date'] = DateFormat('yyyy-MM-dd', 'en').format(date!);
    }
    if (rating != null) {
      params['rating'] = rating.toString();
    }
    if (keyword != null) {
      params['keyword'] = keyword!;
    }
    if (cityID != null) {
      params['city_id'] = cityID.toString();
    }
    return params;
  }
}
