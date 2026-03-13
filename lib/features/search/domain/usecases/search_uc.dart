import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/search/domain/usecases/sent_keyword_uc.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/search_model.dart';
import '../repository/base_search_repo.dart';

class SearchUc
    extends BaseUseCase<SearchModel, SentKeywordParameters> {
  final BaseSearchRepo baseSearchRepo;

  SearchUc(this.baseSearchRepo);

  @override
  Future<Either<Failure, SearchModel>> call(
      SentKeywordParameters parameters) async {
    return await baseSearchRepo.search(parameters);
  }
}

