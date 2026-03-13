import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';

import '../controller/home_bloc.dart';
import '../widgets/home_body.dart';

class HomeScr extends StatelessWidget {
  const HomeScr({super.key, this.index});
  final int? index;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(builder: (context, state) {
      return HomeBody(
          indexService: index,
          isPropLoading: state.propRequestState == RequestState.loading,
          isPharmLoading: state.pharmRequestState == RequestState.loading,
          isClinicLoading: state.clinicRequestState == RequestState.loading,
          isSalonLoading: state.salonRequestState == RequestState.loading,
          isSalonEnd: state.salonParamsModel.isEnd,
          propList: state.propList,
          pharmList: state.pharmList,
          clinicList: state.clinicList,
          salonList: state.salonList,
          categories: state.categories);
    });
  }
}
