import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/params/params_model.dart';
import '../../../../core/utils/enums.dart';
import '../../../home/data/models/prop_model/prop_model.dart';
import '../../../home/domain/usecases/get_prop_list_uc.dart';
import '../../data/models/prop_detail_model/agent.dart';
import '../../data/models/prop_detail_model/prop_detail_model.dart';
import '../../domain/usecases/get_agent_list_uc.dart';
import '../../domain/usecases/get_prop_detail_uc.dart';

part 'prop_event.dart';
part 'prop_state.dart';

class PropBloc extends Bloc<PropEvent, PropState> {
  final GetPropDetailUc getPropDetailUc;
  final GetPropListUc getPropListUc;
  final GetAgentListUc getAgentListUc;
  PropBloc(
    this.getPropDetailUc,
    this.getPropListUc,
    this.getAgentListUc,
  ) : super(PropState()) {
    on<GetPropDetailEvent>(_getPropDetail);
    on<GetPropListAgentEvent>(_getPropList);
    on<GetAgentListEvent>(_getAgentList);
  }

  FutureOr<void> _getPropDetail(
      GetPropDetailEvent event, Emitter<PropState> emit) async {
    emit(state.copyWith(objectRequestState: RequestState.loading));
    final result = await getPropDetailUc.call(event.getPropDetailParameters);
    result.fold(
        (l) => emit(state.copyWith(objectRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            objectRequestState: RequestState.loaded, propDetailModel: r)));
  }

  FutureOr<void> _getPropList(
      GetPropListAgentEvent event, Emitter<PropState> emit) async {
    emit(state.copyWith(objectRequestState: RequestState.loading));
    final result = await getPropListUc.call(event.getPropParamters);
    result.fold(
        (l) => emit(state.copyWith(objectRequestState: RequestState.error)),
        (r) {
      List<PropModel> propList = List.from(state.propList);
      if (event.getPropParamters.paramsModel.page == 1) {
        propList.clear();
      }

      // update list
      propList.addAll(r.$1);

      //update params
      ParamsModel paramsModel = state.propParamsModel;
      paramsModel = paramsModel.copyWith(
          isEnd: r.$2, page: state.propParamsModel.page! + 1);

      emit(state.copyWith(
          objectRequestState: RequestState.loaded,
          propList: propList,
          propParamsModel: paramsModel));
    });
  }

  FutureOr<void> _getAgentList(
      GetAgentListEvent event, Emitter<PropState> emit) async {
    emit(state.copyWith(objectRequestState: RequestState.loading));
    final result = await getAgentListUc.call(event.getAgentListParameters);
    result.fold(
        (l) => emit(state.copyWith(objectRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            objectRequestState: RequestState.loaded, agentList: r)));
  }
}
