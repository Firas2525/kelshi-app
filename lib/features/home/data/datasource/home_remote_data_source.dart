import 'dart:convert';
import 'dart:developer';
import 'package:super_app/core/network/local_shared.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import 'package:super_app/features/healthcare/data/models/radiology_model.dart';
import 'package:super_app/features/home/data/models/business_model/business_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/home/data/models/saved_model.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/domain/usecases/save_item_uc.dart';
import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../../../profile/data/models/currency_model.dart';
import '../../../salon/data/models/salon_model/salon_model.dart';
import '../../domain/usecases/get_salons_uc.dart';
import '../models/category_model.dart';

abstract class BaseHomeRemoteDataSource {
  Future<(List<PropModel>, bool)> getProp(GetPropParamters parameters);
  Future<List<SalonModel>> getSalons(GetSalonsParameters parameters);
  Future<SavedModel> saveItem(SaveItemParameters parameters);
  Future<SavedModel> getSaveItems(NoParameters parameters);
  Future<Map<String, List<CategoryModel>>> getCategories(
      NoParameters parameters);
}

class HomeRemoteDataSource extends BaseHomeRemoteDataSource {
  @override
  Future<(List<PropModel>, bool)> getProp(GetPropParamters parameters) async {
    try {
      log('FIELDS: ${parameters.toFields()}');
      final CurrencyModel? currency = LocalShared.getCurrency();

      final String data = await NetworkHttp(
              api: AppApi.getProp(parameters.paramsModel.toQuery().isEmpty
                  ? null
                  : parameters.paramsModel.toQuery()),
              map: parameters.toFields(),
              headers: currency == null
                  ? null
                  : {'currency_id': currency.id.toString()})
          .postMultiData();
      List<PropModel> propList =
          (jsonDecode(data)['data']['properties'] as List)
              .map((e) => PropModel.fromJson(e))
              .toList();
      return (
        propList,
        (jsonDecode(data)['data']['last_page'] as int) <=
            (jsonDecode(data)['data']['current_page'] as int)
      );
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  Future<List<dynamic>> _getBusiness(String query) async {
    try {
      final String data = await NetworkHttp(
              api: AppApi.getBusiness(query.isEmpty ? null : query))
          .getData();
      return jsonDecode(data)['data']['businesses'] as List;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<SavedModel> saveItem(SaveItemParameters parameters) async {
    try {
print( parameters.isLaboratory?"${AppApi.saveLaboratory}${parameters.propertyID}":
parameters.isRadiology?"${AppApi.saveRadiology}":
AppApi.saveItem);
print(parameters.toFileds());
      await NetworkHttp(
              api: parameters.isLaboratory?"${AppApi.saveLaboratory}${parameters.propertyID}":
              parameters.isRadiology?"${AppApi.saveRadiology}":
          AppApi.saveItem
          , isAuth: true, map: parameters.toFileds())
          .postMultiData();
      return await getSaveItems(NoParameters());
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<SavedModel> getSaveItems(NoParameters parameters) async {

    try {
      final data = await NetworkHttp(
        api: AppApi.getSaveItems,
        isAuth: true,
      ).getData();
      final list = jsonDecode(data)['data'] as List;
      final listProp = list
          .where((e) => e['property'] != null)
          .toList()
          .map((e) => PropModel.fromJson(e['property']))
          .toList();
      print("ok prop");
      final listBuss = list
          .where((e) => e['business'] != null)
          .toList()
          .map((e) => BusinessModel.fromJson(e['business']))
          .toList();

      print("ok bussn");
      final listDoc = list
          .where((e) => e['doctors'] != null)
          .toList()
          .map((e) => DoctorModel.fromJson(e['doctors'])).toList();

      print("ok doctors");
      final listLab = list
          .where((e) => e['laboratory'] != null)
          .toList()
          .map((e) => LaboratoryModel.fromJson(e['laboratory']))
          .toList();

      print("ok lab");
      final listRad = list
           .where((e) => e['radiology'] != null)
           .toList()
           .map((e) => RadiologyModel.fromJson(e['radiology']))
           .toList();

      print("ok rad");
      return SavedModel(
          properties: listProp,
          businesses: listBuss,
          doctors: listDoc,
          laboratories: listLab,
          radiologies: listRad);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<Map<String, List<CategoryModel>>> getCategories(
      NoParameters parameters) async {
    try {
      final data = await NetworkHttp(
        api: AppApi.getCategories,
      ).getData();
      final map = jsonDecode(data)['data'];
      return CategoryModel.extractGroupedProperties(map);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<SalonModel>> getSalons(GetSalonsParameters parameters) async {
    try {
      log('PARAMETERS Salons: ${parameters.paramsModel.toQuery()} ${parameters.paramsModel.page}');
      final data = await _getBusiness(parameters.paramsModel.toQuery());

      return data.map((e) => SalonModel.fromJson(e)).toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }
}
