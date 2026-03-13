import 'dart:convert';

import 'package:super_app/features/cars/data/models/car_model/car_model.dart';

import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/utils/app_api.dart';
import '../../../home/data/models/prop_model/prop_model.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../salon/data/models/salon_model/salon_model.dart';
import '../../domain/usecases/save_hs_uc.dart';
import '../../domain/usecases/save_salon_uc.dart';
import '../../domain/usecases/save_car_uc.dart';
import '../../domain/usecases/save_prop_uc.dart';

abstract class BaseSaveRemoteDataSource {
  //save prop
  Future<List<PropModel>> saveProp(SavePropParameters parameters);

  Future<(List<PropModel>, List<SalonModel>)> getSaveProp(
      NoParameters parameters);

  //save cars
  Future<List<CarModel>> getSaveCar(NoParameters parameters);

  Future<List<CarModel>> saveCar(SaveCarParameters parameters);

  //save salon
  Future<List<SalonModel>> saveSalon(SaveSalonParameters parameters);

  //save home service
  Future<List<GModelService>> saveHs(SaveHsParameters parameters);

  Future<List<GModelService>> getSaveHs(NoParameters parameters);
}

class SaveRemoteDataSource extends BaseSaveRemoteDataSource {
  @override
  Future<List<PropModel>> saveProp(SavePropParameters parameters) async {
    try {
      await NetworkHttp(
          api: AppApi.saveItem,
          isAuth: true,
          map: {'property_id': parameters.propID.toString()}).postMultiData();
      final data = await getSaveProp(NoParameters());
      return data.$1;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<(List<PropModel>, List<SalonModel>)> getSaveProp(
      NoParameters parameters) async {
    try {
      final data = await NetworkHttp(
        api: AppApi.getSaveItems,
        isAuth: true,
      ).getData();
      final list = jsonDecode(data)['data'] as List;
      final List<PropModel> propList = [];
      final List<SalonModel> salonList = [];
      for (var element in list) {
        if (element['property'] != null) {
          propList.add(PropModel.fromJson(element['property']));
        }
        if (element['business'] != null) {
          if (element['business']['type'] == 'salon') {
            salonList.add(SalonModel.fromJson(element['business']));
          }
        }
      }
      return (propList, salonList);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<CarModel>> getSaveCar(NoParameters parameters) async {
    try {
      final data = await NetworkHttp(
        api: AppApi.getSaveCars,
        isAuth: true,
      ).getData();
      return (jsonDecode(data)['data'] as List)
          .map((e) => CarModel.fromJson(e['car'], saveID: e['id']))
          .toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<CarModel>> saveCar(SaveCarParameters parameters) async {
    try {
      await NetworkHttp(
          api: AppApi.saveCar,
          isAuth: true,
          map: {'car_id': parameters.carID.toString()}).postMultiData();
      return await getSaveCar(NoParameters());
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<SalonModel>> saveSalon(SaveSalonParameters parameters) async {
    try {
      await NetworkHttp(
          api: AppApi.saveItem,
          isAuth: true,
          map: {'business_id': parameters.salonID.toString()}).postMultiData();
      final data = await getSaveProp(NoParameters());
      return data.$2;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<GModelService>> saveHs(SaveHsParameters parameters) async {
    try {
      await NetworkHttp(
              api: AppApi.saveHomeService,
              isAuth: true,
              map: {'service_id': parameters.homeServiceID.toString()})
          .postMultiData();
      final data = await getSaveHs(NoParameters());
      return data;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<GModelService>> getSaveHs(NoParameters parameters) async {
    try {
      final data = await NetworkHttp(
        api: AppApi.getSaveHs,
        isAuth: true,
      ).getData();
      return (jsonDecode(data)['data'] as List)
          .map((e) => GModelService.fromJson(e))
          .toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }
}
