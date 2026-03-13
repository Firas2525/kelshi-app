import 'package:either_dart/either.dart';
import 'package:super_app/features/search/data/models/latest_search_model.dart';
import 'package:super_app/features/search/data/models/popular_search_model.dart';
import 'package:super_app/features/search/data/models/suggestion_model.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../home/data/models/prop_model/prop_model.dart';
import '../../data/models/search_model.dart';
import '../usecases/sent_keyword_uc.dart';

abstract class BaseSearchRepo {
  Future<Either<Failure, List<PopularSearchModel>>> getPopular(
      NoParameters parameters);
  Future<Either<Failure, List<LatestSearchModel>>> getLatest(
      NoParameters parameters);
  Future<Either<Failure, List<PropModel>>> sentKeyword(
      SentKeywordParameters parameters);
  Future<Either<Failure, SearchModel>> search(
      SentKeywordParameters parameters);
  Future<Either<Failure, List<SuggestionModel>>> getSuggestions(
      GetSuggestionsUcParameters parameters);
}
