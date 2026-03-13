import 'dart:convert';
import 'package:super_app/app.dart';
import 'package:super_app/features/profile/data/models/currency_model.dart';
import 'package:super_app/features/profile/data/models/profile_model/profile_model.dart';
import 'package:super_app/features/profile/domain/usecases/change_pass_uc.dart';
import 'package:super_app/features/profile/domain/usecases/send_help_uc.dart';
import 'package:super_app/features/profile/domain/usecases/update_user_uc.dart';

import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/utils/app_api.dart';
import '../../domain/usecases/save_leads_uc.dart';

abstract class BaseProfileRemoteDataSource {
  Future<ProfileModel> getCurrentUser(NoParameters parameters);
  Future<ProfileModel> updateUser(UpdateUserParameters parameters);
  Future<void> changePass(ChangePassParameters parameters);
  Future<List<CurrencyModel>> getCurList(NoParameters parameters);
  Future<void> sendHelp(SendHelpParameters parameters);
  Future<void> saveLeads(SaveLeadsParameters parameters);
}

class ProfileRemoteDataSource extends BaseProfileRemoteDataSource {
  @override
  Future<ProfileModel> getCurrentUser(NoParameters parameters) async {
    try {
      final String data =
          await NetworkHttp(api: AppApi.getCurrentUser, isAuth: true).getData();
      return ProfileModel.fromJson(jsonDecode(data)['data']);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<ProfileModel> updateUser(UpdateUserParameters parameters) async {
    try {
      final String data = await NetworkHttp(
              api: AppApi.updateUser,
              isAuth: true,
              image: parameters.imagePath,
              map: parameters.toFileds())
          .postMultiData();
      App.snackBar(body: 'Profile Updated successfuly', isSucess: true);
      return ProfileModel.fromJson(jsonDecode(data)['data']['user']);
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<void> changePass(ChangePassParameters parameters) async {
    try {
      await NetworkHttp(
              api: AppApi.changePassword,
              isAuth: true,
              map: parameters.toFileds())
          .postMultiData();
      App.snackBar(body: 'Password changed successfuly', isSucess: true);
      return;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<void> sendHelp(SendHelpParameters parameters) async {
    try {
      await NetworkHttp(api: AppApi.sendHelp, map: parameters.toFileds())
          .postMultiData();
      App.snackBar(
          body: 'We get your message, we will contact you soon!',
          isSucess: true);
      return;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<void> saveLeads(SaveLeadsParameters parameters) async {
    try {
      await NetworkHttp(
              api: AppApi.saveLeads,
              isAuth: true,
              map: {'property_id': parameters.propertyID.toString()})
          .postMultiData();
      return;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<CurrencyModel>> getCurList(NoParameters parameters) async {
    try {
      final data = await NetworkHttp(
        api: AppApi.getCurrencies,
      ).getData();
      List<CurrencyModel> currencies =
          (jsonDecode(data)['data']['currencies'] as List)
              .map((e) => CurrencyModel.fromJson(e))
              .toList();
      App.currencies = List.from(currencies);
      return currencies;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }
}
