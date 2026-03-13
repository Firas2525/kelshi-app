part of 'home_bloc.dart';

class HomeState extends Equatable {
  final RequestState propRequestState;
  final RequestState pharmRequestState;
  final RequestState clinicRequestState;
  final RequestState salonRequestState;
  final RequestState savePropRequestState;
  final int savePropID;
  final List<PropModel> propList;
  final List<PropModel> propSaveList;
  final List<BusinessModel> pharmList;
  final List<BusinessModel> clinicList;
  final List<BusinessModel> pharmSaveList;
  final List<BusinessModel> clinicSaveList;
  final List<DoctorModel> doctorSaveList;
  final List<DoctorModel> nurseSaveList;
  final List<RadiologyModel> radiologySaveList;
  final List<LaboratoryModel> laboratorySaveList;
  final List<SalonModel> salonList;

  final Map<String, List<CategoryModel>> categories;
  final GetPropParamters getPropParamters;
  final ParamsModel salonParamsModel;
  final int naviBottomIndex;
   final bool homeBack;
  const HomeState({
    this.propRequestState = RequestState.loaded,
    this.pharmRequestState = RequestState.loaded,
    this.clinicRequestState = RequestState.loaded,
    this.salonRequestState = RequestState.loaded,
    this.savePropRequestState = RequestState.loaded,
    this.savePropID = -1,
    this.naviBottomIndex=0,
    this.homeBack=false,
    this.propList = const [],
    this.propSaveList = const [],
    this.pharmSaveList = const [],
    this.clinicSaveList = const [],
    this.doctorSaveList = const [],
    this.nurseSaveList = const [],
    this.laboratorySaveList = const [],
    this.radiologySaveList = const [],
    this.pharmList = const [],
    this.clinicList = const [],
    this.salonList = const [],
    this.categories = const {},
    this.getPropParamters = const GetPropParamters(
        paramsModel: ParamsModel(isEnd: false, page: 1, rowCount: null)),
    this.salonParamsModel =
        const ParamsModel(isEnd: false, objectType: ObjectType.salon, page: 1),
  });

  HomeState copyWith(
      {RequestState? propRequestState,
      RequestState? pharmRequestState,
      RequestState? clinicRequestState,
      RequestState? salonRequestState,
      RequestState? savePropRequestState,
        int? naviBottomIndex,
      int? savePropID,
      bool? homeBack,
      List<PropModel>? propList,
      List<PropModel>? propSaveList,
      List<BusinessModel>? pharmList,
      List<BusinessModel>? clinicList,
      List<BusinessModel>? clinicSaveList,
      List<RadiologyModel>? radiologySaveList,
      List<LaboratoryModel>? laboratorySaveList,
      List<BusinessModel>? pharmSaveList,
      List<DoctorModel>? doctorSaveList,
      List<DoctorModel>? nurseSaveList,
      List<SalonModel>? salonList,
      Map<String, List<CategoryModel>>? categories,
      GetPropParamters? getPropParamters,
      ParamsModel? pharmParamsModel,
      ParamsModel? clinicParamsModel,
      ParamsModel? salonParamsModel}) {
    return HomeState(
        propRequestState: propRequestState ?? this.propRequestState,
        pharmRequestState: pharmRequestState ?? this.pharmRequestState,
        clinicRequestState: clinicRequestState ?? this.clinicRequestState,
        salonRequestState: salonRequestState ?? this.salonRequestState,
        savePropRequestState: savePropRequestState ?? this.savePropRequestState,
        savePropID: savePropID ?? this.savePropID,
        propList: propList ?? this.propList,
        propSaveList: propSaveList ?? this.propSaveList,
        clinicSaveList: clinicSaveList ?? this.clinicSaveList,
        pharmSaveList: pharmSaveList ?? this.pharmSaveList,
        doctorSaveList: doctorSaveList ?? this.doctorSaveList,
        nurseSaveList: nurseSaveList ?? this.nurseSaveList,
        laboratorySaveList: laboratorySaveList ?? this.laboratorySaveList,
        radiologySaveList: radiologySaveList ?? this.radiologySaveList,
        pharmList: pharmList ?? this.pharmList,
        clinicList: clinicList ?? this.clinicList,
        salonList: salonList ?? this.salonList,
        categories: categories ?? this.categories,
        getPropParamters: getPropParamters ?? this.getPropParamters,
        salonParamsModel: salonParamsModel ?? this.salonParamsModel,
    naviBottomIndex: naviBottomIndex??this.naviBottomIndex,homeBack: homeBack??false
    );
  }

  @override
  List<Object> get props => [
        propRequestState,
        pharmRequestState,
        clinicRequestState,
        salonRequestState,
        savePropRequestState,
    clinicSaveList,
    pharmSaveList,
    nurseSaveList,
    doctorSaveList,
    radiologySaveList,
    laboratorySaveList,
        savePropID,
        propList,
        propSaveList,
        pharmList,
        clinicList,
        salonList,
        categories,
        getPropParamters,
        salonParamsModel,
    naviBottomIndex
      ];
}
