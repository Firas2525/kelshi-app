import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/utils/enums.dart';
import '../../../cars/data/models/car_model/car_model.dart';
import '../../../home/data/models/prop_model/prop_model.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../salon/data/models/salon_model/salon_model.dart';
import '../../domain/usecases/get_save_car_uc.dart';
import '../../domain/usecases/get_save_hs_uc.dart';
import '../../domain/usecases/get_save_items_uc.dart';
import '../../domain/usecases/save_car_uc.dart';
import '../../domain/usecases/save_hs_uc.dart';
import '../../domain/usecases/save_prop_uc.dart';
import '../../domain/usecases/save_salon_uc.dart';

part 'save_event.dart';

part 'save_state.dart';

class SaveBloc extends Bloc<SaveEvent, SaveState> {
  final SavePropUc saveItemUc;
  final GetSaveItemsUc getSaveItemsUc;
  final GetSaveCarUc getSaveCarUc;
  final SaveCarUc saveCarUc;
  final SaveSalonUc saveSalonUc;

  final SaveHsUc saveHsUc;
  final GetSaveHsUc getSaveHsUc;

  SaveBloc(this.saveItemUc, this.getSaveItemsUc, this.getSaveCarUc,
      this.saveCarUc, this.saveSalonUc, this.saveHsUc, this.getSaveHsUc)
      : super(SaveState()) {
    on<SavePropEvent>(_saveItem);
    on<GetSavePropEvent>(_getSaveItems);
    on<GetSaveCarEvent>(_getSaveCar);
    on<SaveCarEvent>(_saveCar);
    on<SaveSalonEvent>(_saveSalon);

    on<GetSaveHsEvent>(_getSaveHs);
    on<SaveHomeServiceEvent>(_saveHomeService);
  }

  FutureOr<void> _saveItem(SavePropEvent event, Emitter<SaveState> emit) async {
    emit(state.copyWith(
        savePropRequestState: RequestState.loading,
        savePropID: event.savePropParameters.propID));
    final result = await saveItemUc.call(event.savePropParameters);
    result.fold(
        (l) => emit(state.copyWith(
            savePropRequestState: RequestState.error, savePropID: -1)),
        (r) => emit(state.copyWith(
            savePropRequestState: RequestState.loaded,
            propSaveList: r,
            savePropID: -1)));
  }

  FutureOr<void> _getSaveItems(
      GetSavePropEvent event, Emitter<SaveState> emit) async {
    emit(state.copyWith(savePropRequestState: RequestState.loading));
    final result = await getSaveItemsUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(savePropRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            savePropRequestState: RequestState.loaded, propSaveList: r.$1)));
  }

  FutureOr<void> _getSaveCar(
      GetSaveCarEvent event, Emitter<SaveState> emit) async {
    emit(state.copyWith(saveCarRequestState: RequestState.loading));
    final result = await getSaveCarUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(saveCarRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            saveCarRequestState: RequestState.loaded, carSaveList: r)));
  }

  FutureOr<void> _saveCar(SaveCarEvent event, Emitter<SaveState> emit) async {
    emit(state.copyWith(
        saveCarRequestState: RequestState.loading,
        saveCarID: event.saveCarParameters.carID));
    final result = await saveCarUc.call(event.saveCarParameters);
    result.fold(
        (l) => emit(state.copyWith(
            saveCarRequestState: RequestState.error, savePropID: -1)),
        (r) => emit(state.copyWith(
            saveCarRequestState: RequestState.loaded,
            carSaveList: r,
            saveCarID: -1)));
  }

  FutureOr<void> _saveSalon(
      SaveSalonEvent event, Emitter<SaveState> emit) async {
    emit(state.copyWith(
        saveSalonRequestState: RequestState.loading,
        saveSalonID: event.saveSalonParameters.salonID));
    final result = await saveSalonUc.call(event.saveSalonParameters);
    result.fold(
        (l) => emit(state.copyWith(
            saveSalonRequestState: RequestState.error, saveSalonID: -1)),
        (r) => emit(state.copyWith(
            saveSalonRequestState: RequestState.loaded,
            salonSaveList: r,
            saveSalonID: -1)));
  }

  FutureOr<void> _getSaveHs(
      GetSaveHsEvent event, Emitter<SaveState> emit) async {
    emit(state.copyWith(saveHsRequestState: RequestState.loading));
    final result = await getSaveHsUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(saveHsRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            saveHsRequestState: RequestState.loaded, hsSaveList: r)));
  }

  FutureOr<void> _saveHomeService(
      SaveHomeServiceEvent event, Emitter<SaveState> emit) async {
    emit(state.copyWith(
        saveHsRequestState: RequestState.loading,
        saveHsID: event.saveHsParameters.homeServiceID));
    final result = await saveHsUc.call(event.saveHsParameters);
    result.fold(
        (l) => emit(state.copyWith(
            saveHsRequestState: RequestState.error, saveHsID: -1)),
        (r) => emit(state.copyWith(
            saveHsRequestState: RequestState.loaded,
            hsSaveList: r,
            saveHsID: -1)));
  }
}
