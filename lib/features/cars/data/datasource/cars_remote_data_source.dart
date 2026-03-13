import 'dart:convert';
import 'dart:developer';

import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';

import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../../domain/usecases/get_cars_models_uc.dart';
import '../../domain/usecases/get_cars_uc.dart';
import '../../domain/usecases/inquiry_car_uc.dart';
import '../models/car_model/car_color_model.dart';

abstract class BaseCarsRemoteDataSource {
  Future<(List<CarMakeModel>, List<CarColorModel>)> getCarsMakes(
      NoParameters parameters);
  Future<List<CarMakeModel>> getCarsModels(GetCarsModelsParameters parameters);
  Future<List<CarModel>> getCars(GetCarsParameters parameters);
  Future<void> inquiryCar(InquiryCarParameters parameters);
}

class CarsRemoteDataSource extends BaseCarsRemoteDataSource {
  @override
  Future<(List<CarMakeModel>, List<CarColorModel>)> getCarsMakes(
      NoParameters parameters) async {
    try {
      final data = await NetworkHttp(api: AppApi.getCarsMakes).getData();
      final List<CarMakeModel> carMakesModels =
          (jsonDecode(data)['data'] as List)
              .map((e) => CarMakeModel.fromJson(e))
              .toList();
      final List<CarColorModel> colors = await _getColors();
      AppColors.carsColors = List.from(colors);
      return (carMakesModels, colors);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  Future<List<CarColorModel>> _getColors() async {
    try {
      final data = await NetworkHttp(api: AppApi.getCarColors).getData();
      return (jsonDecode(data)['data'] as List)
          .map((e) => CarColorModel.fromJson(e))
          .toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<CarModel>> getCars(GetCarsParameters parameters) async {
    try {
      final data =
          await NetworkHttp(api: AppApi.getCars, map: parameters.toFields())
              .postMultiData();
      return (jsonDecode(data)['data']['cars'] as List)
          .map((e) => CarModel.fromJson(e))
          .toList();
    } catch (e) {
      log('ERROR: $e');

      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<CarMakeModel>> getCarsModels(
      GetCarsModelsParameters parameters) async {
    try {
      final data = await NetworkHttp(
              api: AppApi.getCarsModel, params: parameters.toParams())
          .getData();
      return (jsonDecode(data)['data'] as List)
          .map((e) => CarMakeModel.fromJson(e))
          .toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<void> inquiryCar(InquiryCarParameters parameters) async {
    try {
      await NetworkHttp(
              isAuth: true,
              api: AppApi.inquiryCar,
              params: parameters.toParams())
          .postMultiData();
      return;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }
}

