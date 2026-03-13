import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/booked_appointments/presentation/controller/appoint_bloc.dart';

import '../../../../core/services/services_locator.dart';
import '../widgets/booked_appoint_body.dart';

class BaScreen extends StatelessWidget {
  const BaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AppointBloc>(),
      child: BlocBuilder<AppointBloc, AppointState>(builder: (context, state) {
        return BookedAppointBody(
          appointList: state.appointList,
          declineAppointID: state.declineAppointID,
          deleteLoading: state.declineRequestState == RequestState.loading,
          isLoading: state.appointRequestState == RequestState.loading,
        );
      }),
    );
  }
}
