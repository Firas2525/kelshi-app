import 'dart:convert';

import 'package:super_app/features/home_service/data/models/service_category_model.dart';

import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/utils/app_api.dart';

abstract class BaseEntainRemoteDataSource {
  Future<List<ServiceCategoryModel>> getEntainCategories(
      NoParameters parameters);
}


class EntainRemoteDataSource extends BaseEntainRemoteDataSource {
  @override
  Future<List<ServiceCategoryModel>> getEntainCategories(
      NoParameters parameters) async {
    try {
      final String data =
          await NetworkHttp(api: AppApi.getEntainCategories).getData();
      return (jsonDecode(data)['data'] as List)
          .map((e) => ServiceCategoryModel.fromJson(e))
          .toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }
}
