import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/filters/data/models/filters_model/filters_model.dart';
import 'package:super_app/features/filters/domain/usecases/get_filters_uc.dart';
import 'package:super_app/features/filters/domain/usecases/get_max_distance.dart';
import 'package:super_app/features/user/domain/usecases/get_cities_uc.dart';

import '../../../../app.dart';
import '../../../../core/utils/enums.dart';
import '../../../home/data/models/prop_model/sub_category.dart';
import '../../domain/usecases/get_sub_categories_uc.dart';
import '../widgets/filters_body.dart';

part 'filters_event.dart';
part 'filters_state.dart';

class FiltersBloc extends Bloc<FiltersEvent, FiltersState> {
  final GetFiltersUc getFiltersUc;
  final GetSubCategoriesUc getSubCategoriesUc;
  final GetCitiesUc getCitiesUc;
  final GetMaxDistanceUc getMaxDistanceUc;

  FiltersBloc(this.getFiltersUc, this.getCitiesUc, this.getSubCategoriesUc, this.getMaxDistanceUc)
      : super(FiltersState()) {
    on<GetFiltersEvent>(_getFilters);
    on<GetSubCategoriesEvent>(_getSubCategories);
    on<SaveFiltersPickedParametersEvent>(_saveFiltersickedParameters);
    on<GetMaxDistanceEvent>(_getMaxDistanceEvent);
  }

  FutureOr<void> _getFilters(
      GetFiltersEvent event, Emitter<FiltersState> emit) async {
    emit(state.copyWith(filtersRequestState: RequestState.loading));
    final result = await getFiltersUc.call(event.noParameters);
    await getCitiesUc.call(NoParameters());
    result.fold(
        (l) => emit(state.copyWith(filtersRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            filtersRequestState: RequestState.loaded, filtersModel: r)));
  }



   FutureOr<void> _getMaxDistanceEvent(
      GetMaxDistanceEvent event, Emitter<FiltersState> emit) async {
    emit(state.copyWith(filtersRequestState: RequestState.loading));
    final result = await getMaxDistanceUc.call(event.getMaxDistanceParameters);
    result.fold(
        (l) => emit(state.copyWith(filtersRequestState: RequestState.error)),
        (r) {

          event.getMaxDistanceParameters.type=="doctor"?
            emit(state.copyWith(
                filtersRequestState: RequestState.loaded,
                maxDistanceForDoctor: r,
            )): event.getMaxDistanceParameters.type=="nurse"?
            emit(state.copyWith(
                filtersRequestState: RequestState.loaded,
                maxDistanceForNurse: r,
            )):event.getMaxDistanceParameters.type=="pharmacy"?
            emit(state.copyWith(
                filtersRequestState: RequestState.loaded,
                maxDistanceForPharmacy: r,
            )):
          emit(state.copyWith(
            filtersRequestState: RequestState.loaded,
            maxDistanceForClinic: r,
          ))
          ;
        });
  }

   FutureOr<void> _getSubCategories(
      GetSubCategoriesEvent event, Emitter<FiltersState> emit) async {
    emit(state.copyWith(filtersRequestState: RequestState.loading));
    final result = await getSubCategoriesUc.call(event.getSubCategoriesParameters);
    await getCitiesUc.call(NoParameters());
    result.fold(
        (l) => emit(state.copyWith(filtersRequestState: RequestState.error)),
        (r) =>
            event.getSubCategoriesParameters.categoryID==2?
            emit(state.copyWith(
                filtersRequestState: RequestState.loaded, healthSubCategories: r)):
            emit(state.copyWith(
            filtersRequestState: RequestState.loaded, subCategories: r)));
  }

  FutureOr<void> _saveFiltersickedParameters(
      SaveFiltersPickedParametersEvent event, Emitter<FiltersState> emit) {
    emit(state.copyWith(filtersRequestState: RequestState.loading));
    emit(state.copyWith(
        filtersRequestState: RequestState.loaded,
        filtersPickedParameters: event.filtersPickedParameters));
  }
}
