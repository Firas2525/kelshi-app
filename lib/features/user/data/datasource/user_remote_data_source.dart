import 'dart:convert';
import 'package:super_app/app.dart';
import 'package:super_app/core/network/local_shared.dart';
import 'package:super_app/core/network/network_http.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/app_api.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import 'package:super_app/features/user/data/models/user_model/user_model.dart';
import 'package:super_app/features/user/domain/usecases/forgot_pass_uc.dart';
import 'package:super_app/features/user/domain/usecases/login_uc.dart';
import 'package:super_app/features/user/domain/usecases/register_uc.dart';
import 'package:super_app/features/user/domain/usecases/verify_otp_uc.dart';

import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';

abstract class BaseUserRemoteDataSource {
  Future<void> login(LoginParameters parameters);
  Future<void> register(RegisterParameters parameters);
  Future<void> forgotPass(ForgotPassParameters parameters);
  Future<void> verifyOtp(VerifyOtpParameters parameters);
  Future<List<CityModel>> getCities(NoParameters parameters);
}

class UserRemoteDataSource extends BaseUserRemoteDataSource {
  @override
  Future<List<CityModel>> getCities(NoParameters parameters) async {
    try {
      final String data = await NetworkHttp(api: AppApi.getCities).postData();

      List<CityModel> cities = (jsonDecode(data)['data'] as List)
          .map((e) => CityModel.fromJson(e))
          .toList();
      App.cities = cities;
      return cities;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<void> login(LoginParameters parameters) async {
    try {
      final String data = await NetworkHttp(api: AppApi.login, map: {
        'email': parameters.email,
        'password': parameters.password,
        'fcm_token': parameters.fcmToken
      }).postMultiData();
      // App.userModelContainer = UserModel.fromJson(jsonDecode(data)['data']);
      // await _sendVerOtp(parameters.email);
      App.userModel = UserModel.fromJson(jsonDecode(data)['data']);
      await LocalShared.setUserModel(App.userModel);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<void> register(RegisterParameters parameters) async {
    try {
      final String data = await NetworkHttp(
          api: AppApi.register,
          image: parameters.image,
          map: {
            'type': 'user',
            'name': parameters.name,
            'email': parameters.email,
            'password': parameters.password,
            'password_confirmation': parameters.confPassword,
            'phone': parameters.phone,
            'city_id': parameters.cityID.toString(),
            'language_id': App.lang.id.toString(),
            'lat': '0.0',
            'lng': '0.0'
          }).postMultiData();

      App.userModel = UserModel.fromJson(jsonDecode(data)['data']);
      await LocalShared.setUserModel(App.userModel);
      // App.userModelContainer = UserModel.fromJson(jsonDecode(data)['data']);
      // await _sendVerOtp(parameters.email);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<void> forgotPass(ForgotPassParameters parameters) async {
    try {
      final String data = await NetworkHttp(api: AppApi.forgotPass, map: {
        'email': parameters.email,
      }).postMultiData();
      App.snackBar(body: jsonDecode(data)['message'], isSucess: true);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<void> verifyOtp(VerifyOtpParameters parameters) async {
    try {
      final String data = await NetworkHttp(
              api: AppApi.verifyOtp,
              isAuth: true,
              map: {'email': parameters.email, 'otp': parameters.otp})
          .postMultiData();
      App.userModel = App.userModelContainer;
      await LocalShared.setUserModel(App.userModel);
      App.snackBar(body: jsonDecode(data)['message'], isSucess: true);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  Future<void> _sendVerOtp(String email) async {
    try {
      final String data = await NetworkHttp(
              api: AppApi.sendVerOtp,
              map: {
                'email': email,
              },
              isAuth: true)
          .postMultiData();
      App.snackBar(body: jsonDecode(data)['message'], isSucess: true);
    } catch (e) {
      throw e as String;
    }
  }
}
