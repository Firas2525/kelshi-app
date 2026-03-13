import 'dart:convert';

import 'package:super_app/app.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/booked_appointments/data/models/appoint_model/appoint_model.dart';
import 'package:super_app/generated/l10n.dart';

import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../../domain/usecases/decline_appoint_uc.dart';

abstract class BaseAppointRemoteDataSource {
  Future<List<AppointModel>> getAppointList(NoParameters parameters);
  Future<void> declineAppoint(DeclineAppointParameters parameters);
}

class AppointRemoteDataSource extends BaseAppointRemoteDataSource {
  @override
  Future<List<AppointModel>> getAppointList(NoParameters parameters) async {
    try {
      final data = await NetworkHttp(api: AppApi.getBookedAppoint, isAuth: true)
          .getData();
      final map = jsonDecode(data)['data'];
      return (map as List).map((e) => AppointModel.fromJson(e)).toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<void> declineAppoint(DeclineAppointParameters parameters) async {
    try {
     await NetworkHttp(
          api: AppApi.cancelAppoint,
          isAuth: true,
          map: {'booking_id': parameters.appointID.toString()}).postMultiData();
      App.snackBar(
          body: S
              .of(App.scaffoldMessengerKey.currentContext!)
              .appointment_canceled_successfully,
          isSucess: true);
      return;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }
}
