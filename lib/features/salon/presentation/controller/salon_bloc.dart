import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/filters/domain/usecases/get_sub_categories_uc.dart';
import 'package:super_app/features/home/data/models/prop_model/sub_category.dart';
import 'package:super_app/features/salon/domain/usecases/book_salon_uc.dart';
import 'package:super_app/features/salon/domain/usecases/get_services_salon_uc.dart';

import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/utils/enums.dart';
import '../../../start/domain/usecases/get_business_by_id_uc.dart';
import '../../data/models/salon_model/salon_model.dart';
import '../../domain/usecases/add_review_uc.dart';

part 'salon_event.dart';
part 'salon_state.dart';

class SalonBloc extends Bloc<SalonEvent, SalonState> {
  final GetServicesSalonUc getServicesSalonUc;
  final BookUc bookSalonUc;
  final AddReviewUc addReviewUc;
  final GetSubCategoriesUc getSubCategoriesUc;
  final GetBusinessByIdUc getBusinessByIdUc;

  SalonBloc(this.getServicesSalonUc, this.bookSalonUc, this.addReviewUc,
      this.getSubCategoriesUc,  this.getBusinessByIdUc)
      : super(SalonState()) {
    on<GetServicesSalonEvent>(_getServicesSalon);
    on<BookSalonEvent>(_bookSalon);
    on<AddReviewEvent>(_addReview);
    on<GetSalonCategoriesEvent>(_getSalonCategories);
    on<GetSalonByIdEvent>(_getSalon);
  }

  FutureOr<void> _getServicesSalon(
      GetServicesSalonEvent event, Emitter<SalonState> emit) async {
    emit(state.copyWith(servicesRequestState: RequestState.loading));
    final result =
        await getServicesSalonUc.call(event.getServicesSalonParameters);
    result.fold(
        (l) => emit(state.copyWith(servicesRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            servicesRequestState: RequestState.loaded, services: r)));
  }

  FutureOr<void> _addReview(
      AddReviewEvent event, Emitter<SalonState> emit) async {
    emit(state.copyWith(servicesRequestState: RequestState.loading));
    final result = await addReviewUc.call(event.addReviewParameters);
    result.fold(
        (l) => emit(state.copyWith(servicesRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            servicesRequestState: RequestState.loaded, services: r)));
  }

  FutureOr<void> _bookSalon(
      BookSalonEvent event, Emitter<SalonState> emit) async {
    emit(state.copyWith(salonRequestState: RequestState.loading));
    final result = await bookSalonUc.call(event.bookSalonParameters);
    result.fold(
        (l) => emit(state.copyWith(salonRequestState: RequestState.error)),
        (r) => emit(state.copyWith(salonRequestState: RequestState.loaded)));
  }

  FutureOr<void> _getSalonCategories(
      GetSalonCategoriesEvent event, Emitter<SalonState> emit) async {
    emit(state.copyWith(servicesRequestState: RequestState.loading));
    final result =
        await getSubCategoriesUc.call(event.getSubCategoriesParameters);
    result.fold(
        (l) => emit(state.copyWith(servicesRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            servicesRequestState: RequestState.loaded, subcategories: r)));
  }


  FutureOr<void>_getSalon(
      GetSalonByIdEvent event, Emitter<SalonState> emit) async {
    emit(state.copyWith(salonByIdRequestState: RequestState.loading));
    final result =
    await getBusinessByIdUc.call(event.getBusinessByIdParameters);
    result.fold(
            (l) => emit(state.copyWith(salonByIdRequestState: RequestState.error)),
            (r) => emit(state.copyWith(
            salonByIdRequestState: RequestState.loaded,salon: r.salon)));
  }
}
