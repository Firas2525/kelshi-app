import 'dart:convert';
import 'dart:developer';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/general_models/home_service_model/g_model_service.dart';
import 'package:super_app/features/home_service/domain/usecases/add_home_service_review_uc.dart';
import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../../domain/usecases/get_service_uc.dart';
import '../../domain/usecases/get_services_uc.dart';
import '../models/service_category_model.dart';

abstract class BaseHomeServRemoteDataSource {
  Future<List<ServiceCategoryModel>> getServicesCategories(
      NoParameters parameters);
  Future<List<GModelService>> getSuggestedServices(NoParameters parameters);
  Future<(List<GModelService>, bool)> getServices(
      GetHomeServicesParameters parameters);
  Future<GModelService> addReview(AddHomeServiceReviewParameters parameters);
  Future<GModelService> getService(GetServiceParameters parameters);
}

class HomeServRemoteDataSource extends BaseHomeServRemoteDataSource {
  @override
  Future<List<ServiceCategoryModel>> getServicesCategories(
      NoParameters parameters) async {
    try {
      final String data =
          await NetworkHttp(api: AppApi.getServicesCategories).getData();
      return (jsonDecode(data)['data'] as List)
          .map((e) => ServiceCategoryModel.fromJson(e))
          .toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<GModelService>> getSuggestedServices(
      NoParameters parameters) async {
    try {
      final String data =
          await NetworkHttp(api: AppApi.getSuggestedServices).getData();
      return (jsonDecode(data)['data']['services'] as List)
          .map((e) => GModelService.fromJson(e))
          .toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<(List<GModelService>, bool)> getServices(
      GetHomeServicesParameters parameters) async {
    try {
      final String data = await NetworkHttp(
              api: AppApi.getHomeServices, params: parameters.toParams())
          .postData();
      List<GModelService> services =
          (jsonDecode(data)['data']['services'] as List)
              .map((e) => GModelService.fromJson(e))
              .toList();
      log('RANGE: MIN PRICE:${parameters.minPrice} MAX PRICE:${parameters.maxPrice}');
      return (
        services,
        (jsonDecode(data)['data']['last_page'] as int) <=
            (jsonDecode(data)['data']['current_page'] as int)
      );
    } catch (e) {
      return (<GModelService>[], true);
      // throw ServerException(
      //     ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<GModelService> addReview(
      AddHomeServiceReviewParameters parameters) async {
    try {
      await NetworkHttp(
              api: AppApi.addHomeServiceReview,
              isAuth: true,
              map: parameters.toFields())
          .postMultiData();
      return await getService(
          GetServiceParameters(serviceID: parameters.serviceID));
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<GModelService> getService(GetServiceParameters parameters) async {
    try {
      final data = await NetworkHttp(
        api: AppApi.showHomeService(parameters.serviceID),
      ).postData();
      return GModelService.fromJson(jsonDecode(data)['data']);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }
}
