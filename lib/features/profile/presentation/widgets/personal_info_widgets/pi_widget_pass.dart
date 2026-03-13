import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/profile/domain/usecases/change_pass_uc.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../../generated/l10n.dart';

class PiWidgetPass extends StatefulWidget {
  const PiWidgetPass(
      {super.key, required this.onSave, required this.isLoading});
  final Function() onSave;
  final bool isLoading;

  @override
  State<PiWidgetPass> createState() => _PiWidgetPassState();
}

class _PiWidgetPassState extends State<PiWidgetPass> {
  final TextEditingController newPassword = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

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
              // GWidgetTxtField(hintTxt: 'Old Password', isPassword: true),
              // SizedBox(height: 15),
              GWidgetTxtField(
                  hintTxt: S.of(context).NewPassword,
                  isPassword: true,
                  controller: newPassword),
              SizedBox(height: 15),
              GWidgetTxtField(
                  hintTxt: S.of(context).ConfirmNewPassword,
                  isPassword: true,
                  controller: confirmPassword),
              SizedBox(height: 25),
              GWidgetButton(
                  backgroundColor: AppColors.primary,
                  isLoading: widget.isLoading,
                  onPressed: () {
                    if (newPassword.text.isEmpty) {
                      App.snackBar(
                          body: S.of(context).NewPassword, isSucess: false);
                      return;
                    }
                    if (confirmPassword.text.isEmpty) {
                      App.snackBar(
                          body: S.of(context).ConfirmNewPasswordRequired,
                          isSucess: false);
                      return;
                    }
                    context.read<ProfileBloc>().add(ChangePassEvent(
                        changePassParameters: ChangePassParameters(
                            newPassword: newPassword.text,
                            newPasswordConfirmation: confirmPassword.text)));
                  },
                  text: S.of(context).Save,
                  raduis: 40,
                  padding: 5)
            ],
          );
        });
  }
}
