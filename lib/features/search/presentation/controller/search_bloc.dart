import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/params/params_model.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_makes_uc.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_uc.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/hospital_model.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import 'package:super_app/features/healthcare/data/models/radiology_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_clinics_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_pharmacies_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_uc.dart';
import 'package:super_app/features/healthcare/presentation/controller/healthcare_bloc.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_salons_uc.dart';
import 'package:super_app/features/search/data/models/latest_search_model.dart';
import 'package:super_app/features/search/data/models/popular_search_model.dart';
import 'package:super_app/features/search/domain/usecases/get_latest_search_uc.dart';
import 'package:super_app/features/search/domain/usecases/get_popular_search_uc.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';
import 'package:super_app/features/search/domain/usecases/sent_keyword_uc.dart';

import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/utils/enums.dart';
import '../../../healthcare/data/models/pharmacy_model.dart';
import '../../../salon/data/models/salon_model/salon_model.dart';
import '../../data/models/search_model.dart';
import '../../data/models/suggestion_model.dart';
import '../../domain/usecases/search_uc.dart';

part 'search_event.dart';

part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final GetLatestSearchUc getLatestSearchUc;
  final GetPopularSearchUc getPopularSearchUc;
  final GetPropListUc getPropListUc;
  final SentKeywordUc sentKeywordUc;
  final GetSalonsUc getSalonsUc;
  final GetPharmaciesUc getPharmaciesUc;
  final GetClinicsUc getClinicsUc;
  final GetDoctorsUc getDoctorsUc;
  final GetNursesUc getNursesUc;
  final GetCarsUc getCarsUc;
  final GetHospitalUc getHospitalUc;
  final GetRadiologyUc getRadiologyUc;
  final GetLaboratoryUc getLaboratoryUc;
  final GetSuggestionsUc getSuggestionsUc;
  final SearchUc searchUc;

  SearchBloc(
      this.getLatestSearchUc,
      this.getPopularSearchUc,
      this.getPropListUc,
      this.sentKeywordUc,
      this.getSalonsUc,
      this.getClinicsUc,
      this.getDoctorsUc,
      this.getNursesUc,
      this.getPharmaciesUc,
      this.getSuggestionsUc,
      this.getCarsUc,
      this.getHospitalUc,
      this.getRadiologyUc,
      this.getLaboratoryUc,
      this.searchUc)
      : super(SearchState()) {
    on<GetLatestSearchEvent>(_getLatestSearch);
    on<GetPopularSearchEvent>(_getPopularSearch);
    on<GetPropListSearchEvent>(_getPropListSearch);
    on<GetSalonListSearchEvent>(_getSalonList);
    on<GetCarsListSearchEvent>(_getCarList);
    on<GetPharmaciesListSearchEvent>(_getPharmacyList);
    on<GetClinicsListSearchEvent>(_getClinicList);
    on<GetNursesListSearchEvent>(_getNursesList);
    on<GetDoctorsListSearchEvent>(_getDoctorsList);
    on<GetHospitalsListSearchEvent>(_getHospitalsList);
    on<GetLaboratoriesListSearchEvent>(_getLaboratoriesList);
    on<GetRadiologiesListSearchEvent>(_getRadiologiesList);
    on<GetSuggestionsEvent>(_getSuggestions);
    on<ClearSuggestionsEvent>(_clearSuggestions);
    on<GetSearchEvent>(_getSearch);
  }

  FutureOr<void> _getSuggestions(
      GetSuggestionsEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        suggestionsRequestState: RequestState.loading,
        suggestionsList: [],));
    final result = await getSuggestionsUc.call(event.getSuggestionsUcParameters);

    result.fold(
        (l) => emit(state.copyWith(
            suggestionsRequestState: RequestState.error,)),
        (r) async {
      emit(state.copyWith(
          suggestionsRequestState: RequestState.loaded,
          suggestionsList: r,));
    });
  }

  FutureOr<void> _clearSuggestions(
      ClearSuggestionsEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
      suggestionsRequestState: RequestState.loaded,
      suggestionsList: [],
    ));
  }


  FutureOr<void> _getHospitalsList(
      GetHospitalsListSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        searchRequestState: RequestState.loading,
        hospitalList: state.hospitalList,
        searchHealthcareNumber: state.searchHealthcareNumber - 1));
    final result = await getHospitalUc.call(event.getHospitalsParameters);

    result.fold(
        (l) => emit(state.copyWith(
            searchRequestState: RequestState.error,
            searchHealthcareNumber: state.searchHealthcareNumber + 1)),
        (r) async {
      emit(state.copyWith(
          searchRequestState: RequestState.loaded,
          hospitalList: r.$1,
          searchHealthcareNumber: state.searchHealthcareNumber + 1));
    });
  }

  FutureOr<void> _getRadiologiesList(
      GetRadiologiesListSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        searchRequestState: RequestState.loading,
        radiologyList: state.radiologyList,
        searchHealthcareNumber: state.searchHealthcareNumber - 1));
    final result = await getRadiologyUc.call(event.getRadiologiesParameters);

    result.fold(
        (l) => emit(state.copyWith(
            searchRequestState: RequestState.error,
            searchHealthcareNumber: state.searchHealthcareNumber + 1)),
        (r) async {
      emit(state.copyWith(
          searchRequestState: RequestState.loaded,
          radiologyList: r.$1,
          searchHealthcareNumber: state.searchHealthcareNumber + 1));
    });
  }

  FutureOr<void> _getLaboratoriesList(
      GetLaboratoriesListSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        searchRequestState: RequestState.loading,
        laboratoryList: state.laboratoryList,
        searchHealthcareNumber: state.searchHealthcareNumber - 1));
    final result = await getLaboratoryUc.call(event.getLaboratoriesParameters);

    result.fold(
        (l) => emit(state.copyWith(
            searchRequestState: RequestState.error,
            searchHealthcareNumber: state.searchHealthcareNumber + 1)),
        (r) async {
      emit(state.copyWith(
          searchRequestState: RequestState.loaded,
          laboratoryList: r.$1,
          searchHealthcareNumber: state.searchHealthcareNumber + 1));
    });
  }

  FutureOr<void> _getDoctorsList(
      GetDoctorsListSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        searchRequestState: RequestState.loading,
        doctorList: state.doctorList,
        searchHealthcareNumber: state.searchHealthcareNumber - 1));
    final result = await getDoctorsUc.call(event.getDoctorsParameters);

    result.fold(
        (l) => emit(state.copyWith(
            searchRequestState: RequestState.error,
            searchHealthcareNumber: state.searchHealthcareNumber + 1)),
        (r) async {
      emit(state.copyWith(
          searchRequestState: RequestState.loaded,
          doctorList: r.$1,
          searchHealthcareNumber: state.searchHealthcareNumber + 1));
    });
  }

  FutureOr<void> _getNursesList(
      GetNursesListSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        searchRequestState: RequestState.loading,
        nursesList: state.nursesList,
        searchHealthcareNumber: state.searchHealthcareNumber - 1));
    final result = await getNursesUc.call(event.getNursesParameters);

    result.fold(
        (l) => emit(state.copyWith(
            searchRequestState: RequestState.error,
            searchHealthcareNumber: state.searchHealthcareNumber + 1)),
        (r) async {
      emit(state.copyWith(
          searchRequestState: RequestState.loaded,
          nursesList: r.$1,
          searchHealthcareNumber: state.searchHealthcareNumber + 1));
    });
  }

  FutureOr<void> _getLatestSearch(
      GetLatestSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(latestRequestState: RequestState.loading));
    final result = await getLatestSearchUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(latestRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            latestRequestState: RequestState.loaded, latestSearch: r)));
  }

  FutureOr<void> _getPopularSearch(
      GetPopularSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(popularRequestState: RequestState.loading));
    final result = await getPopularSearchUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(popularRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            popularRequestState: RequestState.loaded, popularSearch: r)));
  }

  FutureOr<void> _getSalonList(
      GetSalonListSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        searchRequestState: RequestState.loading,
        salonList: event.getSalonsParameters.paramsModel.page == 1
            ? []
            : state.salonList));
    final result = await getSalonsUc.call(event.getSalonsParameters);

    result.fold(
        (l) => emit(state.copyWith(searchRequestState: RequestState.error)),
        (r) async {
      List<SalonModel> salonList = List.from(state.salonList);

      // update list
      salonList.addAll(r);
      ParamsModel paramsModel = event.getSalonsParameters.paramsModel;
      paramsModel = paramsModel.copyWith(
          isEnd: r.length < App.rowCountHttp, page: paramsModel.page! + 1);
      //update params
      emit(state.copyWith(
          searchRequestState: RequestState.loaded,
          salonList: salonList,
          salonParamsModel: paramsModel));
      if (App.userModel.token != null) {
        await sentKeywordUc.call(SentKeywordParameters(
            keyWord: event.getSalonsParameters.paramsModel.keyword ?? ''));
      }
    });

    // emit(state.copyWith(searchRequestState: RequestState.loading));
    // final result = await getSalonsUc.call(event.getSalonsParameters);
    // result.fold(
    //     (l) => emit(state.copyWith(searchRequestState: RequestState.error)),
    //     (r) => emit(state.copyWith(
    //         searchRequestState: RequestState.loaded, salonList: r)));
  }

  FutureOr<void> _getCarList(
      GetCarsListSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        searchRequestState: RequestState.loading, carList: state.carList));
    final result = await getCarsUc.call(event.getCarsParameters);
    result.fold(
        (l) => emit(state.copyWith(searchRequestState: RequestState.error)),
        (r) async {
      List<CarModel> carList = List.from(state.carList);

      // update list
      carList.addAll(r);

      emit(state.copyWith(
        searchRequestState: RequestState.loaded,
        carList: carList,
      ));
      if (App.userModel.token != null) {
        await sentKeywordUc.call(SentKeywordParameters(
            keyWord: event.getCarsParameters.keyword ?? ''));
      }
    });

    // emit(state.copyWith(searchRequestState: RequestState.loading));
    // final result = await getSalonsUc.call(event.getSalonsParameters);
    // result.fold(
    //     (l) => emit(state.copyWith(searchRequestState: RequestState.error)),
    //     (r) => emit(state.copyWith(
    //         searchRequestState: RequestState.loaded, salonList: r)));
  }

  FutureOr<void> _getPharmacyList(
      GetPharmaciesListSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        searchRequestState: RequestState.loading,
        pharmacyList: state.pharmacyList,
        searchHealthcareNumber: state.searchHealthcareNumber - 1));
    final result = await getPharmaciesUc.call(event.getPharmaciesParameters);

    result.fold(
        (l) => emit(state.copyWith(
            searchRequestState: RequestState.error,
            searchHealthcareNumber: state.searchHealthcareNumber + 1)), (r) {
      List<PharmacyModel> pharmacyList = r.$1;

      emit(state.copyWith(
          searchRequestState: RequestState.loaded,
          pharmacyList: pharmacyList,
          searchHealthcareNumber: state.searchHealthcareNumber + 1));
    });
    if (App.userModel.token != null &&
        event.getPharmaciesParameters.paramsModel?.keyword != "") {
      await sentKeywordUc.call(SentKeywordParameters(
          keyWord: event.getPharmaciesParameters.paramsModel?.keyword ?? ''));
    }
  }

  FutureOr<void> _getClinicList(
      GetClinicsListSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        searchRequestState: RequestState.loading,
        clinicList: state.clinicList,
        searchHealthcareNumber: state.searchHealthcareNumber - 1));
    final result = await getClinicsUc.call(event.getClinicsParameters);

    result.fold(
        (l) => emit(state.copyWith(
            searchRequestState: RequestState.error,
            searchHealthcareNumber: state.searchHealthcareNumber + 1)),
        (r) async {
      emit(state.copyWith(
          searchRequestState: RequestState.loaded,
          clinicList: r.$1,
          searchHealthcareNumber: state.searchHealthcareNumber + 1));
    });
  }

  FutureOr<void> _getPropListSearch(
      GetPropListSearchEvent event, Emitter<SearchState> emit) async {
    emit(state.copyWith(
        searchRequestState: RequestState.loading,
        propList: event.getPropParamters.paramsModel.page == 1
            ? []
            : state.propList));
    final result = await getPropListUc.call(event.getPropParamters);

    result.fold(
        (l) => emit(state.copyWith(searchRequestState: RequestState.error)),
        (r) {
      List<PropModel> propList = List.from(state.propList);

      // update list
      propList.addAll(r.$1);

      //update params
      emit(state.copyWith(
          searchRequestState: RequestState.loaded,
          propList: propList,
          propParamsModel: ParamsModel(
              isEnd: r.$2,
              page: event.getPropParamters.paramsModel.page! + 1,
              rowCount: null)));
    });
    if (App.userModel.token != null) {
      await sentKeywordUc.call(
          SentKeywordParameters(keyWord: event.getPropParamters.keyword ?? ''));
    }
  }

  final Set<int> _inFlightPages = {}; // moved out? (we will add a field, but replace here first)

  FutureOr<void> _getSearch(
      GetSearchEvent event, Emitter<SearchState> emit) async {
    //App.scaffoldMessengerKey.currentContext!.read<SearchBloc>().add(ClearSuggestionsEvent());

    final int page = event.sentKeywordParameters.page ?? 1;

    // If this is a fresh search (page == 1), clear in-flight bookkeeping so new flow can proceed
    if (page == 1) {
      _inFlightPages.clear();
      print('New search for "${event.sentKeywordParameters.keyWord}": cleared in-flight pages');
    }

    // Skip duplicate in-flight page requests
    print('Attempting request for page $page; in-flight: $_inFlightPages');
    if (_inFlightPages.contains(page)) {
      print('Skipping duplicate in-flight page $page');
      return;
    }
    _inFlightPages.add(page);
    print('Added page $page to in-flight pages: $_inFlightPages');

    // normalize parameters to ensure page is set
    final normalizedParams = SentKeywordParameters(
        keyWord: event.sentKeywordParameters.keyWord,
        page: page,
        isEnd: event.sentKeywordParameters.isEnd,
        type: event.sentKeywordParameters.type,
        params: event.sentKeywordParameters.params);

    emit(state.copyWith(
        publicSearchRequestState: RequestState.loading,
        propList: state.propList,
        doctorList: state.doctorList,
        nursesList: state.nursesList,
        pharmacyList: state.pharmacyList,
        clinicList: state.clinicList,
        hospitalList: state.hospitalList,
        radiologyList: state.radiologyList,
        laboratoryList: state.laboratoryList,
        carList: state.carList,
        salonList: state.salonList,

        homeServiceList: state.homeServiceList,
        searchRequestState: event.sentKeywordParameters.keyWord==state.sentKeywordParameters.keyWord &&
            event.sentKeywordParameters.page!=1?
        RequestState.loaded:RequestState.loading,
        searchResults: page==1 ? []:state.searchResults,
        sentKeywordParameters: normalizedParams));    try {
      final result = await searchUc.call(normalizedParams);

      result.fold((l) => emit(state.copyWith(publicSearchRequestState: RequestState.error)), (r) {
        List<dynamic> search = [];
        // start with existing results and mark seen keys
        final seen = <String>{};
        for (var item in state.searchResults) {
          String key;
          if (item is PropModel) key = 'PropModel_${item.id}';
          else if (item is SalonModel) key = 'SalonModel_${item.id}';
          else if (item is CarModel) key = 'CarModel_${item.id}';
          else if (item is GModelService) key = 'GModelService_${item.id ?? item.hashCode}';
          else if (item is PharmacyModel) key = 'PharmacyModel_${item.id}';
          else if (item is ClinicModel) key = 'ClinicModel_${item.id}';
          else if (item is Hospital) key = 'Hospital_${item.id}';
          else if (item is DoctorModel) key = 'DoctorModel_${item.id}';
          else if (item is LaboratoryModel) key = 'LaboratoryModel_${item.id}';
          else if (item is RadiologyModel) key = 'RadiologyModel_${item.id}';
          else key = '${item.runtimeType}_${item.hashCode}';
          seen.add(key);
          search.add(item);
        }

// determine if this is the last page based on total items returned
      final totalReturned = (r.propertyList?.length ?? 0) +
          (r.salonList?.length ?? 0) +
          (r.pharmacyList?.length ?? 0) +
          (r.clinicList?.length ?? 0) +
          (r.doctorList?.length ?? 0) +
          (r.nurseList?.length ?? 0) +
          (r.hospitalList?.length ?? 0) +
          (r.carList?.length ?? 0) +
          (r.radiologyList?.length ?? 0) +
          (r.laboratoryList?.length ?? 0) +
          (r.homeServiceList?.length ?? 0);

      bool end = false;

      // If the total returned across all categories is less than page size, it's the last page
      if (totalReturned < App.rowCountHttp) {
        end = true;
      }

      print('Search page $page returned $totalReturned items; end=$end');

      // helper to add unique items
      void addUnique(List<dynamic>? list, String typePrefix, String Function(dynamic) idGetter) {
        if (list == null) return;
        for (var item in list) {
          final key = '${typePrefix}_${idGetter(item)}';
          if (!seen.contains(key)) {
            seen.add(key);
            search.add(item);
          }
        }
      }

      addUnique(r.homeServiceList, 'GModelService', (it) => (it as GModelService).id?.toString() ?? it.hashCode.toString());
      addUnique(r.carList, 'CarModel', (it) => (it as CarModel).id.toString());
      addUnique(r.laboratoryList, 'LaboratoryModel', (it) => (it as LaboratoryModel).id.toString());
      addUnique(r.radiologyList, 'RadiologyModel', (it) => (it as RadiologyModel).id.toString());
      addUnique(r.salonList, 'SalonModel', (it) => (it as SalonModel).id.toString());
      addUnique(r.propertyList, 'PropModel', (it) => (it as PropModel).id.toString());
      addUnique(r.pharmacyList, 'PharmacyModel', (it) => (it as PharmacyModel).id.toString());
      addUnique(r.clinicList, 'ClinicModel', (it) => (it as ClinicModel).id.toString());
      addUnique(r.hospitalList, 'Hospital', (it) => (it as Hospital).id.toString());
      addUnique(r.doctorList, 'DoctorModel', (it) => (it as DoctorModel).id.toString());
      addUnique(r.nurseList, 'DoctorModel', (it) => (it as DoctorModel).id.toString());

        emit(state.copyWith(
            publicSearchRequestState: RequestState.loaded,
            propList: r.propertyList,
            clinicList: r.clinicList,
            pharmacyList: r.pharmacyList,
            nursesList: r.nurseList,
            doctorList: r.doctorList,
            hospitalList: r.hospitalList,
            salonList: r.salonList,
            homeServiceList: r.homeServiceList,
            carList: r.carList,
            radiologyList: r.radiologyList,
            laboratoryList: r.laboratoryList,
            searchResults: search,
            searchRequestState: RequestState.loaded,
            sentKeywordParameters: SentKeywordParameters(
                keyWord: state.sentKeywordParameters.keyWord,
                page: (state.sentKeywordParameters.page ?? 1) + 1,
              type: state.sentKeywordParameters.type,
              params: state.sentKeywordParameters.params,
              isEnd: end
            )));
      });
    } finally {
      _inFlightPages.remove(page);

      print('Removed page $page from in-flight pages: $_inFlightPages');
    }
    /*if (App.userModel.token != null) {
      await sentKeywordUc.call(SentKeywordParameters(
          keyWord: event.sentKeywordParameters.keyWord ?? ''));
    }*/
  }
}
