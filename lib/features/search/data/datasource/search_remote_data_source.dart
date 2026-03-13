import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/search/data/models/latest_search_model.dart';
import 'package:super_app/features/search/data/models/popular_search_model.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';
import 'package:super_app/features/search/domain/usecases/sent_keyword_uc.dart';

import '../../../../app.dart';
import '../../../../core/network/error/error_message_model.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/network_http.dart';
import '../../../../core/utils/app_api.dart';
import '../../../home/presentation/widgets/get_location.dart';
import '../models/search_model.dart';
import '../models/suggestion_model.dart';

abstract class BaseSearchRemoteDataSource {
  Future<List<LatestSearchModel>> getLatestSearch(NoParameters parameters);
  Future<List<PopularSearchModel>> getPopularSearch(NoParameters parameters);
  Future<List<PropModel>> sentKeyword(SentKeywordParameters parameters);
  Future<SearchModel> search(SentKeywordParameters parameters);
  Future<List<SuggestionModel>> getSuggestions(GetSuggestionsUcParameters parameters);
}

class SearchRemoteDataSource extends BaseSearchRemoteDataSource {
  @override
  Future<List<LatestSearchModel>> getLatestSearch(
      NoParameters parameters) async {
    try {
      final String data =
          await NetworkHttp(api: AppApi.getLatest, isAuth: true).getData();
      List<LatestSearchModel> latestList = (jsonDecode(data)['data'] as List)
          .map((e) => LatestSearchModel.fromJson(e))
          .toList();
      return latestList;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<PopularSearchModel>> getPopularSearch(
      NoParameters parameters) async {
    try {
      final String data = await NetworkHttp(
        api: AppApi.getPopular,
      ).getData();
      List<PopularSearchModel> popularList = (jsonDecode(data)['data'] as List)
          .map((e) => PopularSearchModel.fromJson(e))
          .toList();
      return popularList;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<List<PropModel>> sentKeyword(SentKeywordParameters parameters) async {
    try {
      final data = await NetworkHttp(
              api: "${AppApi.getSearchResults}?keyword=${parameters.keyWord}",
              isAuth: App.userModel.token == null ? false : true)
          .getData();

      List<PropModel> popularList =
          (jsonDecode(data)['data']['properties'] as List)
              .map((e) => PropModel.fromJson(e))
              .toList();
      return popularList;
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }

  @override
  Future<SearchModel> search(SentKeywordParameters parameters)async {
    try {
      String lat = "";
      String lng = "";
      Position? pos = await getCurrentLocation();
      if (pos != null) {
        print("LAT: ${pos.latitude}");
        print("LNG: ${pos.longitude}");
        lat = pos.latitude.toString();
        lng = pos.longitude.toString();
      }
      print(parameters.type);
      print(parameters);
      print(parameters.type==null?
      "${AppApi.getSearchResults}?keyword=${parameters.keyWord
      }&properties_page=${parameters.page
      }&hospital_page=${parameters.page
      }&salon_page=${parameters.page
      }&doctor_page=${parameters.page
      }&nurse_page=${parameters.page
      }&home_services_page=${parameters.page
      }&cars_page=${parameters.page
      }&pharmacy_page=${parameters.page
      }&clinic_page=${parameters.page
      }&laboratories_page=${parameters.page
      }&radiologies_page=${parameters.page
      }":
      "${AppApi.getSearchResults}/healthcare?keyword=${parameters.keyWord
      }&laboratories_page=${parameters.page
      }&hospital_page=${parameters.page
      }&radiologies_page=${parameters.page
      }&doctor_page=${parameters.page
      }&nurse_page=${parameters.page
      }&pharmacy_page=${parameters.page
      }&clinic_page=${parameters.page
      }city_id=${parameters.params?.cityID??null}&lat=${lat
      }&lng=${lng}&radius_km=${parameters.params?.maxDistance!=-1?parameters.params?.maxDistance:null}");
      final data = await NetworkHttp(
              api: parameters.type==null?
              "${AppApi.getSearchResults}?keyword=${parameters.keyWord
              }&properties_page=${parameters.page
              }&hospital_page=${parameters.page
              }&salon_page=${parameters.page
              }&doctor_page=${parameters.page
              }&nurse_page=${parameters.page
              }&home_services_page=${parameters.page
              }&cars_page=${parameters.page
              }&pharmacy_page=${parameters.page
              }&clinic_page=${parameters.page
              }&laboratories_page=${parameters.page
              }&radiologies_page=${parameters.page
              }":
              "${AppApi.getSearchResults}/healthcare?keyword=${parameters.keyWord
              }&laboratories_page=${parameters.page
              }&hospital_page=${parameters.page
              }&radiologies_page=${parameters.page
              }&doctor_page=${parameters.page
              }&nurse_page=${parameters.page
              }&pharmacy_page=${parameters.page
              }&clinic_page=${parameters.page
              }&city_id=${parameters.params?.cityID??""}&lat=${lat 
              }&lng=${lng}&radius_km=${parameters.params?.maxDistance!=-1?parameters.params?.maxDistance:""}",
              isAuth: App.userModel.token == null ? false : true)
          .getData();
      return SearchModel.fromJson(jsonDecode(data));
    } catch (e) {
      throw ServerException(
          ErrorMessageModel.fromJson(jsonDecode(e as String)));
    }
  }
  @override
  Future<List<SuggestionModel>> getSuggestions(GetSuggestionsUcParameters parameters)async {
    try {
      final data = await NetworkHttp(
              api:parameters.type!=null? "${AppApi.getSuggestionResults}?keyword=${parameters.keyWord
              }&type=${parameters.type}":
              "${AppApi.getSuggestionResults}?keyword=${parameters.keyWord
              }"
        ,)
          .getData();
      print("${AppApi.getSuggestionResults}?keyword=${parameters.keyWord
      }&type=${parameters.type}");
      print(data);
      final decoded = jsonDecode(data);
      final raw = decoded['data'];
      List<dynamic> list = [];
      if (raw is List) {
        list = raw;
      } else if (raw is Map && raw['data'] is List) {
        list = raw['data'];
      }

      final List<SuggestionModel> sug = list
          .map((e) => SuggestionModel.fromJson(e as Map<String, dynamic>))
          .toList();
      print(sug);
      return sug;
    } catch (e) {
      print(e);
      if (e is String) {
        throw ServerException(
            ErrorMessageModel.fromJson(jsonDecode(e as String)));
      }
      throw ServerException(ErrorMessageModel(statusMessage: e.toString()));
    }
  }
}
