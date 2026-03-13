import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/services_locator.dart';
import '../controller/start_bloc.dart';
import '../widgets/start_body.dart';

class StartScr extends StatelessWidget {
  const StartScr({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => sl<StartBloc>(),
        child: BlocBuilder<StartBloc, StartState>(builder: (context, state) {
          return StartBody(
            carList: state.carList,
            propList: state.propList,
            salonList: state.salonList,
            clinicsList: state.clinicsList,
            pharmaciesList: state.pharmaciesList,
              hsList: state.hsList,
            startData:state.startData
          );
        }));
  }
}
