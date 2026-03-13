import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/params/params_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import 'package:super_app/features/healthcare/data/models/radiology_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/home/domain/usecases/get_categories_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_save_items_uc.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';

import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/utils/enums.dart';
import '../../data/models/business_model/business_model.dart';
import '../../data/models/category_model.dart';
import '../../domain/usecases/get_salons_uc.dart';
import '../../domain/usecases/save_item_uc.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetSalonsUc getSalonsUc;
  final GetPropListUc getPropListUc;
  final SaveItemUc saveItemUc;
  final GetHomeSaveItemsUc getSaveItemsUc;
  final GetCategoriesUc getCategoriesUc;

  HomeBloc(this.getSalonsUc, this.getPropListUc, this.saveItemUc,
      this.getSaveItemsUc, this.getCategoriesUc)
      : super(HomeState()) {
    on<GetPropEvent>(_getProp);
    on<GetSalonEvent>(_getSalon);
    on<SaveItemEvent>(_saveItem);
    on<GetSaveItemsEvent>(_getSaveItems);
    on<GetCategoriesEvent>(_getCategories);
    on<ChangeNaviBottomIndexEvent>(_changeNaviBottomIndexEvent);
  }

  FutureOr<void> _getProp(GetPropEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(
        propRequestState: RequestState.loading,
        propList: event.getPropParamters.paramsModel.page == 1
            ? []
            : state.propList));
    final result = await getPropListUc.call(event.getPropParamters);
    result.fold(
        (l) => emit(state.copyWith(propRequestState: RequestState.error)), (r) {
      List<PropModel> propList = List.from(state.propList);

      // update list
      propList.addAll(r.$1);

      //update params
      GetPropParamters getPropParamters = event.getPropParamters;
      getPropParamters = getPropParamters.copyWith(
          paramsModel: ParamsModel(
              isEnd: r.$2,
              page: state.getPropParamters.paramsModel.page! + 1,
              rowCount: null));

      emit(state.copyWith(
          propRequestState: RequestState.loaded,
          propList: propList,
          getPropParamters: getPropParamters));
    });
  }

  FutureOr<void> _getSalon(GetSalonEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(
        salonRequestState: RequestState.loading,
        salonList: event.getSalonParameters.paramsModel.page == 1
            ? []
            : state.salonList));
    final result = await getSalonsUc.call(event.getSalonParameters);
    result.fold(
        (l) => emit(state.copyWith(salonRequestState: RequestState.error)),
        (r) {
      // update list
      List<SalonModel> salonList = List.from(state.salonList);
      salonList.addAll(r);

      //update params
      ParamsModel paramsModel = event.getSalonParameters.paramsModel;
      paramsModel = paramsModel.copyWith(
          isEnd: r.length < App.rowCountHttp, page: paramsModel.page! + 1);
      emit(state.copyWith(
          salonRequestState: RequestState.loaded,
          salonList: salonList,
          salonParamsModel: paramsModel));
    });
  }

  FutureOr<void> _saveItem(SaveItemEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(
        savePropRequestState: RequestState.loading,
        savePropID: event.saveItemParameters.propertyID));
    final result = await saveItemUc.call(event.saveItemParameters);
    result.fold(
        (l) => emit(state.copyWith(
            savePropRequestState: RequestState.error, savePropID: -1)),
        (r) => emit(state.copyWith(
            savePropRequestState: RequestState.loaded,
            propSaveList: r.properties,
            pharmSaveList:
                r.businesses.where((e) => e.type == "pharmacy").toList(),
            doctorSaveList:
            r.doctors.where((e) => e.type == "doctor").toList(),
            nurseSaveList:
            r.doctors.where((e) => e.type == "nurse").toList(),
            clinicSaveList:
                r.businesses.where((e) => e.type == "clinic").toList(),
            laboratorySaveList:
                r.laboratories,
            radiologySaveList:
                r.radiologies,
            savePropID: -1)));
  }

  FutureOr<void> _getSaveItems(
      GetSaveItemsEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(savePropRequestState: RequestState.loading));
    final result = await getSaveItemsUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(savePropRequestState: RequestState.error)),
        (r){
          print(r.businesses.where((e) => e.type == "doctor").toList());
          print("objectvhhvvhvhhvvhvhhvh");
          print(DateTime.now());
          print(r.radiologies);
          print(r.laboratories);
          emit(state.copyWith(
              savePropRequestState: RequestState.loaded,
              propSaveList: r.properties,
              clinicSaveList:
                  r.businesses.where((e) => e.type == "clinic").toList(),
              pharmSaveList:
                  r.businesses.where((e) => e.type == "pharmacy").toList(),
              doctorSaveList:
                  r.doctors.where((e) => e.type == "doctor").toList(),
              nurseSaveList:
                  r.doctors.where((e) => e.type == "nurse").toList(),
              laboratorySaveList:
                  r.laboratories,
              radiologySaveList:
                  r.radiologies,
            ));});
  }

  FutureOr<void> _getCategories(
      GetCategoriesEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(propRequestState: RequestState.loading));
    final result = await getCategoriesUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(propRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            propRequestState: RequestState.loaded, categories: r)));
  }

  FutureOr<void> _changeNaviBottomIndexEvent(
      ChangeNaviBottomIndexEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(
        naviBottomIndex: event.index, homeBack: event.index == 0));
  }
}
