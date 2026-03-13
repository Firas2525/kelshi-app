part of 'save_bloc.dart';

class SaveState extends Equatable {
  //save properties
  final RequestState savePropRequestState;
  final int savePropID;
  final List<PropModel> propSaveList;
  //save cars
  final RequestState saveCarRequestState;
  final int saveCarID;
  final List<CarModel> carSaveList;
  //save salons
  final RequestState saveSalonRequestState;
  final int saveSalonID;
  final List<SalonModel> salonSaveList;
  //save home services
  final RequestState saveHsRequestState;
  final int saveHsID;
  final List<GModelService> hsSaveList;

  const SaveState({
    this.savePropRequestState = RequestState.loaded,
    this.saveCarRequestState = RequestState.loaded,
    this.saveSalonRequestState = RequestState.loaded,
    this.saveHsRequestState = RequestState.loaded,
    this.saveCarID = -1,
    this.carSaveList = const [],
    this.savePropID = -1,
    this.propSaveList = const [],
    this.saveSalonID = -1,
    this.salonSaveList = const [],
    this.saveHsID = -1,
    this.hsSaveList = const [],
  });

  SaveState copyWith({
    RequestState? savePropRequestState,
    int? savePropID,
    List<PropModel>? propSaveList,

    //save cars
    RequestState? saveCarRequestState,
    int? saveCarID,
    List<CarModel>? carSaveList,

    //save salon
    RequestState? saveSalonRequestState,
    int? saveSalonID,
    List<SalonModel>? salonSaveList,

    //save home services
    RequestState? saveHsRequestState,
    int? saveHsID,
    List<GModelService>? hsSaveList,
  }) {
    return SaveState(
      savePropRequestState: savePropRequestState ?? this.savePropRequestState,
      savePropID: savePropID ?? this.savePropID,
      saveCarRequestState: saveCarRequestState ?? this.saveCarRequestState,
      saveCarID: saveCarID ?? this.saveCarID,
      carSaveList: carSaveList ?? this.carSaveList,
      propSaveList: propSaveList ?? this.propSaveList,
      saveSalonRequestState:
          saveSalonRequestState ?? this.saveSalonRequestState,
      saveSalonID: saveSalonID ?? this.saveSalonID,
      salonSaveList: salonSaveList ?? this.salonSaveList,
      saveHsRequestState: saveHsRequestState ?? this.saveHsRequestState,
      saveHsID: saveHsID ?? this.saveHsID,
      hsSaveList: hsSaveList ?? this.hsSaveList,
    );
  }

  @override
  List<Object> get props => [
        savePropRequestState,
        savePropID,
        saveCarRequestState,
        saveCarID,
        carSaveList,
        propSaveList,
        saveSalonRequestState,
        saveSalonID,
        salonSaveList,
        saveHsRequestState,
        saveHsID,
        hsSaveList
      ];
}
