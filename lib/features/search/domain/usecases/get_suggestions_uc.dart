import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/search/domain/usecases/sent_keyword_uc.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/search_model.dart';
import '../../data/models/suggestion_model.dart';
import '../repository/base_search_repo.dart';

class GetSuggestionsUc
    extends BaseUseCase<List<SuggestionModel>, GetSuggestionsUcParameters> {
  final BaseSearchRepo baseSearchRepo;

  GetSuggestionsUc(this.baseSearchRepo);

  @override
  Future<Either<Failure, List<SuggestionModel>>> call(
      GetSuggestionsUcParameters parameters) async {
    return await baseSearchRepo.getSuggestions(parameters);
  }
}


class GetSuggestionsUcParameters extends Equatable {
  final String keyWord;
  final int? page;
  final bool? isEnd;
  final String? type;

  const GetSuggestionsUcParameters({required this.keyWord,this.page,this.isEnd=true,this.type});

  @override
  List<Object?> get props => [keyWord,page,type];
}
