import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';
import '../controller/profile_bloc.dart';
import '../widgets/bodies/help_body.dart';

class HelpScr extends StatelessWidget {
  const HelpScr({super.key});
  static const route = '/HelpScr';

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state.profileRequestState == RequestState.loaded) {
          Navigator.pop(context);
        }
      },
      listenWhen: (previous, current) =>
          previous.profileRequestState != current.profileRequestState,
      builder: (context, state) {
        return HelpBody(
            isLoading: state.profileRequestState == RequestState.loading);
      },
    );
  }
}
