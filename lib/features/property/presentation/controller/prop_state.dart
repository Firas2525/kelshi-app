part of 'prop_bloc.dart';

class PropState extends Equatable {
  final PropDetailModel propDetailModel;
  final List<PropModel> propList;
  final List<Agent> agentList;
  final ParamsModel propParamsModel;

  final RequestState objectRequestState;

  const PropState(
      {this.propDetailModel = const PropDetailModel(),
      this.propList = const [],
      this.agentList = const [],
      this.propParamsModel = const ParamsModel(
        isEnd: false,
        page: 1,
      ),
      this.objectRequestState = RequestState.loaded});

  PropState copyWith({
    PropDetailModel? propDetailModel,
    List<PropModel>? propList,
    List<Agent>? agentList,
    ParamsModel? propParamsModel,
    RequestState? objectRequestState,
  }) {
    return PropState(
      propDetailModel: propDetailModel ?? this.propDetailModel,
      propList: propList ?? this.propList,
      agentList: agentList ?? this.agentList,
      propParamsModel: propParamsModel ?? this.propParamsModel,
      objectRequestState: objectRequestState ?? this.objectRequestState,
    );
  }

  @override
  List<Object> get props => [
        propDetailModel,
        propList,
        agentList,
        propParamsModel,
        objectRequestState
      ];
}
