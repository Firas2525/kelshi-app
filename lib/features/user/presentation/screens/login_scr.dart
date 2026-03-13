import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/general_widgets/g_widget_navi_bottom.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/enums.dart';
import '../controller/user_bloc.dart';
import '../widgets/bodies/login_body.dart';

class LoginScr extends StatelessWidget {
  const LoginScr({super.key});
  static const route = '/LoginScr';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => sl<UserBloc>(),
        child: BlocConsumer<UserBloc, UserState>(
          listener: (context, state) {
            if (state.userRequestState == RequestState.loaded) {
              //TODO verScr
              Navigator.pushReplacementNamed(context, GWidgetNaviBottom.route);
            }
          },
          listenWhen: (previous, current) =>
              previous.userRequestState != current.userRequestState,
          builder: (context, state) => LoginBody(
              isLoading: state.userRequestState == RequestState.loading,
              isForgotPassLoading:
                  state.forgotPassRequestState == RequestState.loading),
        ));
  }
}
