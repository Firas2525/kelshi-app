import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/features/profile/domain/usecases/send_help_uc.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_app_bar.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../../generated/l10n.dart';

class HelpBody extends StatefulWidget {
  const HelpBody({super.key, required this.isLoading});
  final bool isLoading;

  @override
  State<HelpBody> createState() => _HelpBodyState();
}

class _HelpBodyState extends State<HelpBody> {
  final TextEditingController username = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController message = TextEditingController();
  final List<bool> errors = List.generate(3, (index) => false);

  @override
  Widget build(BuildContext context) {
    return GWidgetAppBar(
        widget: Padding(
          padding: EdgeInsets.only(left: 25, right: 25, top: 40),
          child: SingleChildScrollView(
            child: Column(
              children: [
                GWidgetTxtField(
                  hintTxt: S.of(context).UserName,
                  title: S.of(context).UserName,
                  controller: username,
                ),
                SizedBox(height: 20),
                GWidgetTxtField(
                  hintTxt: S.of(context).Email,
                  title: S.of(context).Email,
                  controller: email,
                ),
                SizedBox(height: 20),
                GWidgetTxtField(
                  hintTxt: S.of(context).TypeYourMessage,
                  title: S.of(context).Message,
                  controller: message,
                  height: 180,
                ),
                SizedBox(height: 40),
                GWidgetButton(
                    backgroundColor: AppColors.primary,
                    width: double.infinity,
                    isLoading: widget.isLoading,
                    text: S.of(context).Send,
                    raduis: 50,
                    onPressed: () {
                      if (username.text.isEmpty) {
                        App.snackBar(
                            body: S.of(context).UsernameRequired,
                            isSucess: false);
                        return;
                      }
                      if (email.text.isEmpty) {
                        App.snackBar(
                            body: S.of(context).EmailRequired, isSucess: false);
                        return;
                      }
                      if (message.text.isEmpty) {
                        App.snackBar(
                            body: S.of(context).MessageRequired,
                            isSucess: false);
                        return;
                      }
                      context.read<ProfileBloc>().add(SendHelpEvent(
                          sendHelpParameters: SendHelpParameters(
                              name: username.text,
                              email: email.text,
                              message: message.text)));
                    })
              ],
            ),
          ),
        ),
        title: S.of(context).NeedHelp);
  }
}
