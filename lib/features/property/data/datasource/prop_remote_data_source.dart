import 'dart:convert';
import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/local_shared.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../../../profile/data/models/currency_model.dart';
import '../../domain/usecases/get_agent_list_uc.dart';
import '../models/prop_detail_model/agent.dart';
import '../models/prop_detail_model/prop_detail_model.dart';
import '../../domain/usecases/get_prop_detail_uc.dart';

abstract class BasePropRemoteDataSource {
  Future<PropDetailModel> getPropDetail(GetPropDetailParameters parameters);
  Future<List<Agent>> getAgentList(GetAgentListParameters parameters);
}

class PropRemoteDataSource extends BasePropRemoteDataSource {
  @override
  Future<PropDetailModel> getPropDetail(
      GetPropDetailParameters parameters) async {
    try {
      final CurrencyModel? currency = LocalShared.getCurrency();
      final String data = await NetworkHttp(
          api: AppApi.getPropDetail,
          headers:
              currency == null ? null : {'currency_id': currency.id.toString()},
          map: {'id': parameters.propID.toString()}).postMultiData();
      PropDetailModel propDetailModel =
          PropDetailModel.fromJson(jsonDecode(data)['data']);
      return propDetailModel;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<Agent>> getAgentList(GetAgentListParameters parameters) async {
    try {
      final String data = await NetworkHttp(
          api: AppApi.getAgentList,
          params: {'business_id': parameters.businessID.toString()}).getData();
      return (jsonDecode(data)['data']['agent'] as List)
          .map((e) => Agent.fromJson(e))
          .toList();
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }
}
