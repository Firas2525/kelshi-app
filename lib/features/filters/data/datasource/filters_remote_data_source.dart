import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/filters/data/models/filters_model/filters_model.dart';
import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../../../home/data/models/prop_model/sub_category.dart';
import '../../../home/presentation/widgets/get_location.dart';
import '../../domain/usecases/get_max_distance.dart';
import '../../domain/usecases/get_sub_categories_uc.dart';

abstract class BaseFiltersRemoteDataSource {
  Future<FiltersModel> getFilters(NoParameters parameters);
  Future<List<SubCategory>> getSubCategories(
      GetSubCategoriesParameters parameters);
  Future<int> getMaxDistance(
      GetMaxDistanceParameters parameters);
}

class FiltersRemoteDataSource extends BaseFiltersRemoteDataSource {

  @override
  Future<int> getMaxDistance(
      GetMaxDistanceParameters parameters)
  async {
    String lat = "";
    String lng = "";
    Position? pos = await getCurrentLocation();
    if (pos != null) {
      print("LAT: ${pos.latitude}");
      print("LNG: ${pos.longitude}");
      lat = pos.latitude.toString();
      lng = pos.longitude.toString();
    }
    try {
      Map<String, String> params = parameters.toMap();
      lat != "" && lng != "" ? params.addAll({"user_lat": lat, "user_lng": lng}) : null;
      print(AppApi.getMaxDistance+"?type=${parameters.type}&user_lat=$lat&user_lng=$lng");
      final String data = await NetworkHttp(
        api: AppApi.getMaxDistance+"?type=${parameters.type}&user_lat=$lat&user_lng=$lng",
        //params: params
      ).getData();
      int value = jsonDecode(data)['data']['farthest_distance_km'];

      return value;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<FiltersModel> getFilters(NoParameters parameters) async {
    try {
      final String data = await NetworkHttp(
        api: AppApi.getFilters,
      ).getData();
      return FiltersModel.fromJson(jsonDecode(data)['data']);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<SubCategory>> getSubCategories(
      GetSubCategoriesParameters parameters) async {
    try {
      final String data = await NetworkHttp(
        api: AppApi.getSubCategories(parameters.categoryID),
      ).getData();
      return (jsonDecode(data)['data'] as List)
          .map((e) => SubCategory.fromJson(e))
          .toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

}
