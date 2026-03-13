import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/search/data/datasource/search_remote_data_source.dart';
import 'package:super_app/features/search/data/models/latest_search_model.dart';
import 'package:super_app/features/search/data/models/popular_search_model.dart';
import 'package:super_app/features/search/data/models/search_model.dart';
import 'package:super_app/features/search/data/models/suggestion_model.dart';
import 'package:super_app/features/search/domain/repository/base_search_repo.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';
import 'package:super_app/features/search/domain/usecases/sent_keyword_uc.dart';

import '../../../../core/network/error/exception.dart';
import '../../../home/data/models/prop_model/prop_model.dart';

class SearchRepo extends BaseSearchRepo {
  final BaseSearchRemoteDataSource baseSearchRemoteDataSource;

  SearchRepo(this.baseSearchRemoteDataSource);

  @override
  Future<Either<Failure, List<LatestSearchModel>>> getLatest(
      NoParameters parameters) async {
    try {
      final result =
          await baseSearchRemoteDataSource.getLatestSearch(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<PopularSearchModel>>> getPopular(
      NoParameters parameters) async {
    try {
      final result =
          await baseSearchRemoteDataSource.getPopularSearch(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<PropModel>>> sentKeyword(
      SentKeywordParameters parameters) async {
    try {
      final result = await baseSearchRemoteDataSource.sentKeyword(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, SearchModel>> search(
      SentKeywordParameters parameters) async {
    try {
      final result = await baseSearchRemoteDataSource.search(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
  @override
  Future<Either<Failure, List<SuggestionModel>>> getSuggestions(
      GetSuggestionsUcParameters parameters) async {
    try {
      final result = await baseSearchRemoteDataSource.getSuggestions(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
