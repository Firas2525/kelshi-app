import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/profile/data/models/profile_model/profile_model.dart';
import 'package:super_app/features/profile/domain/usecases/update_user_uc.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../../core/utils/enums.dart';
import '../../../../../generated/l10n.dart';

class PiWidgetUpdateUser extends StatefulWidget {
  const PiWidgetUpdateUser(
      {super.key,
      required this.profileModel,
      required this.isLoading,
      required this.onSave});
  final ProfileModel profileModel;
  final bool isLoading;
  final Function() onSave;

  @override
  State<PiWidgetUpdateUser> createState() => _PiWidgetUpdateUserState();
}

class _PiWidgetUpdateUserState extends State<PiWidgetUpdateUser> {
  TextEditingController name = TextEditingController();
  TextEditingController mobileNumber = TextEditingController();
  TextEditingController email = TextEditingController();

  @override
  void initState() {
    name = TextEditingController(text: widget.profileModel.name);
    mobileNumber = TextEditingController(text: widget.profileModel.phone);
    email = TextEditingController(text: widget.profileModel.email);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state.profileRequestState == RequestState.loaded) {
          widget.onSave();
        }
      },
      listenWhen: (previous, current) =>
          previous.profileRequestState != current.profileRequestState,
      builder: (context, state) {
        return ListView(
          children: [
            GWidgetTxtField(
                controller: name,
                title: S.of(context).UserName,
                hintTxt: S.of(context).UserName),
            SizedBox(height: 20),
            GWidgetTxtField(
                controller: mobileNumber,
                title: S.of(context).MobileNumber,
                hintTxt: S.of(context).MobileNumber,
                isDigitsOnly: true),
            SizedBox(height: 20),
            GWidgetTxtField(
                controller: email,
                title: S.of(context).Email,
                hintTxt: S.of(context).Email),
            SizedBox(height: 40),
            GWidgetButton(
                backgroundColor: AppColors.primary,
                isLoading: widget.isLoading,
                onPressed: () {
                  context.read<ProfileBloc>().add(UpdateUserEvent(
                          updateUserParameters: UpdateUserParameters(
                        email: email.text,
                        name: name.text,
                        phone: mobileNumber.text,
                        cityId: widget.profileModel.city?.id?.toString() ?? '0',
                        languageId:
                            widget.profileModel.languageId?.id?.toString() ??
                                '0',
                      )));
                },
                text: S.of(context).Save,
                raduis: 40,
                padding: 5)
          ],
        );
      },
    );
  }
}
