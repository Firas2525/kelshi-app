import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/general_widgets/g_widget_navi_bottom.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/enums.dart';
import '../controller/user_bloc.dart';
import '../widgets/bodies/ver_body.dart';

class VerScr extends StatefulWidget {
  const VerScr({super.key});
  static const route = '/VerScr';

  @override
  State<VerScr> createState() => _VerScrState();
}

class _VerScrState extends State<VerScr> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => sl<UserBloc>(),
        child: BlocConsumer<UserBloc, UserState>(
          listener: (context, state) {
            if (state.userRequestState == RequestState.loaded) {
              Navigator.pushReplacementNamed(context, GWidgetNaviBottom.route);
            }
          },
          listenWhen: (previous, current) =>
              previous.userRequestState != current.userRequestState,
          builder: (context, state) => VerBody(
            isLoading: state.userRequestState == RequestState.loading,
          ),
        ));
  }
}
