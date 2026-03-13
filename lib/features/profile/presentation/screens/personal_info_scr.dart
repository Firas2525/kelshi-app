import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';
import 'package:super_app/features/profile/presentation/widgets/bodies/personal_info_body.dart';

import '../../../../core/utils/enums.dart';

class PersonalInfoScr extends StatelessWidget {
  const PersonalInfoScr({super.key});
  static const route = '/PersonalInfoScr';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(builder: (context, state) {
      return PersonalInfoBody(
          profileModel: state.profileModel,
          isLoading: state.profileRequestState == RequestState.loading);
    });
  }
}
