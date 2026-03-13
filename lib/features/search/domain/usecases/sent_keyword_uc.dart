import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/params/params_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_search_repo.dart';

class SentKeywordUc
    extends BaseUseCase<List<PropModel>, SentKeywordParameters> {
  final BaseSearchRepo baseSearchRepo;

  SentKeywordUc(this.baseSearchRepo);

  @override
  Future<Either<Failure, List<PropModel>>> call(
      SentKeywordParameters parameters) async {
    return await baseSearchRepo.sentKeyword(parameters);
  }
}

class SentKeywordParameters extends Equatable {
  final String keyWord;
  final int? page;
  final bool? isEnd;
  final String? type;
  final ParamsModel? params;

  const SentKeywordParameters({required this.keyWord,this.page,this.type,this.params,this.isEnd=true});

  @override
  List<Object?> get props => [keyWord,page,isEnd,type,params];
}
