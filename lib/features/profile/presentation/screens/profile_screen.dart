import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/utils/enums.dart';

import '../controller/profile_bloc.dart';
import '../widgets/bodies/profile_body.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(builder: (context, state) {
      return ProfileBody(
          profileModel: state.profileModel,
          isLoading: state.profileRequestState == RequestState.loading);
    });
  }
}
