import 'package:either_dart/either.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/car_model/car_color_model.dart';
import '../repository/base_cars_repo.dart';

class GetCarsUc extends BaseUseCase<List<CarModel>, GetCarsParameters> {
  final BaseCarsRepo baseCarsRepo;

  GetCarsUc(this.baseCarsRepo);

  @override
  Future<Either<Failure, List<CarModel>>> call(
      GetCarsParameters parameters) async {
    return await baseCarsRepo.getCars(parameters);
  }
}

class GetCarsParameters {
  final String? makeID;
  final String? modelID;
  final String? year;
  final CarColorModel? color;
  final String? mileage;
  final String? bodyType; //
  final String? fuelType; //
  final String? transmission;
  final String? minPrice;
  final String? maxPrice;
  final String? keyword;
  final String? carCondition;
  final int? cityID;
  final bool clearData;

  GetCarsParameters({
    this.makeID,
    this.modelID,
    this.year,
    this.color,
    this.mileage,
    this.bodyType,
    this.fuelType,
    this.transmission,
    this.minPrice,
    this.carCondition,
    this.maxPrice,
    this.keyword,
    this.cityID,
    this.clearData = false,
  });

  Map<String, String> toFields() {
    Map<String, String> fields = {};
    if (makeID != null) {
      fields['make_id'] = makeID!;
    }
    if (modelID != null) {
      fields['model_id'] = modelID!;
    }
    if (year != null) {
      fields['year'] = year!;
    }
    if (color != null) {
      fields['color_id'] = color!.id.toString();
    }
    if (mileage != null) {
      fields['mileage'] = mileage!;
    }if (carCondition != null) {
      fields['car_condition'] = carCondition!;
    }
    if (bodyType != null) {
      fields['body_type'] = bodyType!;
    }
    if (fuelType != null) {
      fields['fuel_type'] = fuelType!;
    }
    if (transmission != null) {
      fields['transmission'] = transmission!;
    }
    if (minPrice != null) {
      fields['min_price'] = minPrice!;
    }
    if (maxPrice != null) {
      fields['max_price'] = maxPrice!;
    }
    if (keyword != null) {
      fields['keyword'] = keyword!;
    }
    if (cityID != null) {
      fields['city_id'] = cityID.toString();
    }
    print(fields);
    return fields;
  }
}
