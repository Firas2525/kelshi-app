import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/entertainment/domain/usecases/get_entain_categories_uc.dart';

import '../../../../core/utils/enums.dart';
import '../../../home_service/data/models/service_category_model.dart';

part 'entain_event.dart';
part 'entain_state.dart';

class EntainBloc extends Bloc<EntainEvent, EntainState> {
  final GetEntainCategoriesUc getEntainCategoriesUc;
  EntainBloc(this.getEntainCategoriesUc) : super(EntainState()) {
    on<GetEntainCategoriesEvent>(_getEntainCategories);
  }

  FutureOr<void> _getEntainCategories(
      GetEntainCategoriesEvent event, Emitter<EntainState> emit) async {
    emit(state.copyWith(categoriesRequestState: RequestState.loading));
    final result = await getEntainCategoriesUc.call(event.noParameters);
    result.fold(
        (l) => emit(state.copyWith(categoriesRequestState: RequestState.error)),
        (r) => emit(state.copyWith(
            categoriesRequestState: RequestState.loaded,
            servicesCategories: r)));
  }
}
