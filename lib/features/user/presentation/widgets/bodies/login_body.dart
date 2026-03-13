import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/features/user/domain/usecases/forgot_pass_uc.dart';
import 'package:super_app/features/user/domain/usecases/login_uc.dart';
import 'package:super_app/features/user/presentation/controller/user_bloc.dart';
import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../../generated/l10n.dart';
import '../user_widget_auth.dart';
import '../user_widget_auth_bottom.dart';

class LoginBody extends StatefulWidget {
  const LoginBody(
      {super.key, required this.isLoading, required this.isForgotPassLoading});

  final bool isLoading;
  final bool isForgotPassLoading;

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return UserWidgetAuth(
        title: S.of(context).LogInToYourAccount,
        body: Expanded(
            child: SingleChildScrollView(
          child: Column(
            children: [
              GWidgetTxtField(
                title: S.of(context).Email,
                hintTxt: S.of(context).EnterYourEmail,
                controller: email,
              ),
              const SizedBox(height: 16),
              GWidgetTxtField(
                title: S.of(context).Password,
                hintTxt: S.of(context).EnterYourPassword,
                controller: password,
                isPassword: true,
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () async {
                    if (email.text.isEmpty) {
                      App.snackBar(
                          body: S.of(context).EmailRequired, isSucess: false);
                      return;
                    }
                    context.read<UserBloc>().add(ForgotPassEvent(
                        forgotPassParameters:
                            ForgotPassParameters(email: email.text)));
                  },
                  child: widget.isForgotPassLoading
                      ? GWidgetLoadingCircle(color: Colors.white)
                      : Text(
                          S.of(context).ForgotPassword,
                          style: AppFontStyle(
                                  color:
                                      isLight ? Colors.black87 : Colors.white70,
                                  fontSize: 12.5)
                              .getFontStyle(),
                        ),
                ),
              ),
              const SizedBox(height: 8),
              GWidgetButton(
                  backgroundColor: AppColors.primary,
                  isLoading: widget.isLoading,
                  colorText: Colors.white,
                  text: S.of(context).Login,
                  width: double.infinity,
                  fontSize: 19,
                  onPressed: () async {
                    if (email.text.isEmpty) {
                      App.snackBar(
                          body: S.of(context).EmailRequired, isSucess: false);
                      return;
                    }
                    if (password.text.isEmpty) {
                      App.snackBar(
                          body: S.of(context).ConfirmNewPasswordRequired,
                          isSucess: false);
                      return;
                    }
                    context.read<UserBloc>().add(LoginEvent(
                        loginParameters: LoginParameters(
                            email: email.text,
                            password: password.text,
                            fcmToken: 'fcmToken')));
                  }),
              const SizedBox(height: 40),
              UserWidgetAuthBottom(isLogin: true)
            ],
          ),
        )));
  }
}
