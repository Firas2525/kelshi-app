import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/app.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/params/params_model.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_home_repo.dart';

class GetPropListUc
    extends BaseUseCase<(List<PropModel>, bool), GetPropParamters> {
  final BaseHomeRepo baseHomeRepo;

  GetPropListUc(this.baseHomeRepo);

  @override
  Future<Either<Failure, (List<PropModel>, bool)>> call(
      GetPropParamters parameters) async {
    return await baseHomeRepo.getProp(parameters);
  }
}

class GetPropParamters extends Equatable {
  final ParamsModel paramsModel;
  final List<String>? propertyTypes;
  final String? cityID;
  final String? bathrooms;
  final String? bedRooms;
  final String? businessID; // you can override this anytime
  final String? maxPrice;
  final String? minPrice;
  final String? maxArea;
  final String? minArea;
  final String? condition;
  final String? status;
  final String? furnishingStatus;
  final String? offeringType;
  final String? agentID;
  final String? keyword;

  const GetPropParamters(
      {required this.paramsModel,
      this.propertyTypes,
      this.cityID,
      this.bathrooms,
      this.bedRooms,
      this.businessID,
      this.maxPrice,
      this.minPrice,
      this.maxArea,
      this.minArea,
      this.condition,
      this.status,
      this.furnishingStatus,
      this.offeringType,
      this.agentID,
      this.keyword});

  /// Quick way to change just the business ID at call time.
  GetPropParamters withBusiness(String id) => copyWith(businessID: id);

  GetPropParamters copyWith(
      {ParamsModel? paramsModel,
      List<String>? propertyTypes,
      String? cityID,
      String? bathrooms,
      String? bedRooms,
      String? businessID,
      String? maxPrice,
      String? minPrice,
      String? maxArea,
      String? minArea,
      String? condition,
      String? status,
      String? furnishingStatus,
      String? offeringType,
      String? agentID,
      String? keyword}) {
    return GetPropParamters(
      paramsModel: paramsModel ?? this.paramsModel,
      propertyTypes: propertyTypes ?? this.propertyTypes,
      cityID: cityID ?? this.cityID,
      bathrooms: bathrooms ?? this.bathrooms,
      bedRooms: bedRooms ?? this.bedRooms,
      businessID: businessID ?? this.businessID,
      maxPrice: maxPrice ?? this.maxPrice,
      minPrice: minPrice ?? this.minPrice,
      maxArea: maxArea ?? this.maxArea,
      minArea: minArea ?? this.minArea,
      condition: condition ?? this.condition,
      status: status ?? this.status,
      furnishingStatus: furnishingStatus ?? this.furnishingStatus,
      offeringType: offeringType ?? this.offeringType,
      agentID: agentID ?? this.agentID,
      keyword: keyword ?? this.keyword,
    );
  }

  Map<String, String> toFields() {
    final fields = <String, String>{};
// Optional: send property types as an indexed array if your API expects it.
    if (propertyTypes != null && propertyTypes!.isNotEmpty) {
      for (var i = 0; i < propertyTypes!.length; i++) {
        fields['property_type[$i]'] = propertyTypes![i];
      }
    }
    if (cityID != null) fields['city_id'] = cityID!;
    if (bathrooms != null) fields['bathroom'] = bathrooms!;
    if (bedRooms != null) fields['bedroom'] = bedRooms!;
    if (businessID != null) fields['business_id'] = businessID!;

    if (!(double.parse(maxPrice ?? '0') == App.propertiesPriceRange.end &&
        double.parse(minPrice ?? '0') == App.propertiesPriceRange.start)) {
      if (maxPrice != null) fields['max_price'] = maxPrice!;
      if (minPrice != null) fields['min_price'] = minPrice!;
    }
    if (maxArea != null) fields['max_area'] = maxArea!;
    if (minArea != null) fields['min_area'] = minArea!;

    if (condition != null) fields['condition'] = condition!;
    if (keyword != null) fields['keyword'] = keyword!;
    if (status != null) {
      fields['status'] = status!;
    }
    if (furnishingStatus != null) {
      fields['furnishing_status'] = furnishingStatus!;
    }
    if (offeringType != null) fields['offering_type'] = offeringType!;
    if (agentID != null) fields['agent_id'] = agentID!;

    return fields;
  }

  @override
  List<Object?> get props => [
        paramsModel,
        propertyTypes,
        cityID,
        bathrooms,
        bedRooms,
        businessID,
        maxPrice,
        minPrice,
        maxArea,
        minArea,
        condition,
        status,
        furnishingStatus,
        offeringType,
        agentID,
        keyword
      ];
}
