import 'dart:convert';
import 'package:super_app/features/home_service/domain/usecases/get_service_uc.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../../../home_service/data/datasource/home_serv_remote_data_source.dart';
import '../../domain/usecases/add_review_uc.dart';
import '../../domain/usecases/book_salon_uc.dart';
import '../../domain/usecases/get_services_salon_uc.dart';

abstract class BaseSalonRemoteDataSource {
  Future<List<GModelService>> getServices(
      GetServicesSalonParameters parameters);
  Future<void> bookSalon(BookParameters parameters);
  Future<List<GModelService>> addReview(AddReviewParameters parameters);
}

class SalonRemoteDataSource extends BaseSalonRemoteDataSource {
  @override
  Future<List<GModelService>> getServices(
      GetServicesSalonParameters parameters) async {
    try {
      final String data = await NetworkHttp(api: AppApi.getServices, params: {
        'business_id': parameters.businessID.toString(),
      }).postData();
      List<GModelService> services =
          (jsonDecode(data)['data']['services'] as List)
              .map((e) => GModelService.fromJson(e))
              .toList();
      List<GModelService> updatesServices = [];
      for (var element in services) {
        if (element.id != null) {
          final GModelService service = await HomeServRemoteDataSource()
              .getService(GetServiceParameters(serviceID: element.id!));
          updatesServices.add(service);
        }
      }
      return updatesServices;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<void> bookSalon(BookParameters parameters) async {
    try {
      await NetworkHttp(
              api: AppApi.bookSalon, isAuth: true, map: parameters.toFields())
          .postMultiData();
      return;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<GModelService>> addReview(AddReviewParameters parameters) async {
    try {
      await NetworkHttp(
              api: AppApi.addReview, isAuth: true, map: parameters.toFields())
          .postMultiData();
      return await getServices(
          GetServicesSalonParameters(businessID: parameters.businessID));
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }
}
