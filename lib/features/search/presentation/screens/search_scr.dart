import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/filters/presentation/controller/filters_bloc.dart';
import 'package:super_app/features/search/presentation/controller/search_bloc.dart';
import 'package:super_app/features/search/presentation/widgets/search_body.dart';

import '../../../../core/services/services_locator.dart';

class SearchScr extends StatelessWidget {
  const SearchScr({super.key});

  static const route = '/SearchScr';

  @override
  Widget build(BuildContext context) {
    SearchArgu arguments = SearchArgu(objectType: ObjectType.property);
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, dynamic>) {
      arguments = SearchArgu.fromArgu(args);
    }

    return BlocProvider(
        create: (context) => sl<FiltersBloc>(),
        child: BlocBuilder<FiltersBloc, FiltersState>(
          builder: (context, state) {
            return BlocProvider(
              create: (context) => sl<SearchBloc>()
                ..add(
                  GetPopularSearchEvent(noParameters: NoParameters()),
                ),
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  return SearchBody(
                      objectType: arguments.objectType,
                      latest: state.latestSearch,
                      popular: state.popularSearch,
                      propList: state.propList,
                      salonList: state.salonList,
                      hospitalsList: state.hospitalList,
                      carList: state.carList,
                      clinicList: state.clinicList,
                      pharmacyList: state.pharmacyList,
                      radiologyList: state.radiologyList,
                      laboratoryList: state.laboratoryList,
                      doctorList: state.doctorList,
                      nursesList: state.nursesList,
                      searchHealthcareNumber: state.searchHealthcareNumber,
                      initialKeyword: arguments.keyword,
                      isSearchLoading:
                          state.searchRequestState == RequestState.loading,
                      isLatestLoading:
                          state.latestRequestState == RequestState.loading,
                      isPopularLoading:
                          state.popularRequestState == RequestState.loading);
                },
              ),
            );
          },
        ));
  }
}

class SearchArgu {
  final ObjectType? objectType;
  final String? keyword;

  SearchArgu({required this.objectType, this.keyword});

  Map<String, dynamic> toArgu() =>
      {'objectType': objectType, 'keyword': keyword};

  factory SearchArgu.fromArgu(Map<String, dynamic> argu) {
    return SearchArgu(objectType: argu['objectType'], keyword: argu['keyword']);
  }
}
