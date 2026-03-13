import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import '../../../../core/services/services_locator.dart';
import '../controller/home_serv_bloc.dart';
import '../widgets/hs_categories_widgets/hs_categories_body.dart';

class HsCategoriesScr extends StatelessWidget {
  const HsCategoriesScr({super.key, this.initialKeyword});

  final String? initialKeyword;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeServBloc>()
        ..add(GetServicesCategoriesEvent(noParameters: NoParameters()))
        ..add(GetSuggestedServicesEvent(noParameters: NoParameters())),
      child:
          BlocBuilder<HomeServBloc, HomeServState>(builder: (context, state) {
        return HsCategoriesBody(
            categories: state.servicesCategories,
            servicesCategoriesLoading:
                state.servicesCategoriesRequestState == RequestState.loading,
            suggestedtServices: state.suggestedServices,
            suggestedtServicesLoading:
                state.suggestedServicesRequestState == RequestState.loading,
            services: state.services,
            servicesEnd: state.servicesEnd,
            servicesLoading:
                state.servicesRequestState == RequestState.loading,
            initialKeyword: initialKeyword);
      }),
    );
  }
}
