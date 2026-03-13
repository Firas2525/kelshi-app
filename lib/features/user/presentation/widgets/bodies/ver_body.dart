import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/features/user/domain/usecases/verify_otp_uc.dart';
import 'package:super_app/features/user/presentation/controller/user_bloc.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../../generated/l10n.dart';
import '../user_widget_auth.dart';

class VerBody extends StatefulWidget {
  const VerBody({super.key, required this.isLoading});
  final bool isLoading;

  @override
  State<VerBody> createState() => _VerBodyState();
}

class _VerBodyState extends State<VerBody> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  Widget _buildDigitField(int index) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return GWidgetTxtField(
      hintTxt: '',
      isDigitsOnly: true,
      maxLength: 1,
      controller: _controllers[index],
      focusNode: _focusNodes[index],
      style:
          TextStyle(color: isLight ? Colors.black : Colors.white, fontSize: 22),
      onChanged: (value) {
        if (value.isNotEmpty && index < _focusNodes.length - 1) {
          _focusNodes[index + 1].requestFocus();
        } else if (value.isEmpty && index > 0) {
          _focusNodes[index - 1].requestFocus();
        } else if (value.isNotEmpty && index == 5) {
          _focusNodes[index].unfocus();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return UserWidgetAuth(
      title: S.of(context).PleaseCheckYourEmail,
      unserTitle: Padding(
        padding: EdgeInsets.only(top: 10),
        child: RichText(
          textAlign: TextAlign.start,
          text: TextSpan(
            style: GoogleFonts.roboto(
                fontSize: 14, color: Colors.white, fontWeight: FontWeight.w400),
            children: [
              TextSpan(
                text: S.of(context).EnterVerificationCode,
                style: AppFontStyle(
                        color: isLight ? Colors.black54 : Colors.white54)
                    .getFontStyle(),
              ),
              TextSpan(
                text: App.userModel.user?.email ?? '',
                style: AppFontStyle(
                        color: AppColors.primary, fontWeight: FontWeight.w400)
                    .getFontStyle(),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Row(children: [
            Expanded(child: _buildDigitField(0)),
            SizedBox(width: 10),
            Expanded(child: _buildDigitField(1)),
            SizedBox(width: 10),
            Expanded(child: _buildDigitField(2)),
            SizedBox(width: 10),
            Expanded(child: _buildDigitField(3)),
            SizedBox(width: 10),
            Expanded(child: _buildDigitField(4)),
            SizedBox(width: 10),
            Expanded(child: _buildDigitField(5)),
          ]),
          SizedBox(height: 25),
          GWidgetButton(
            backgroundColor: AppColors.primary,
            width: double.infinity,
            isLoading: widget.isLoading,
            colorText: Colors.white,
            text: S.of(context).Verification,
            fontSize: 19,
            onPressed: () {
              final code =
                  _controllers.map((controller) => controller.text).join();
              if (code.length >= 6) {
                context.read<UserBloc>().add(VerifyOtpEvent(
                    verifyOtpParameters: VerifyOtpParameters(
                        email: App.userModel.user?.email ??
                            App.userModelContainer.user?.email ??
                            '',
                        otp: code)));
              } else {
                App.snackBar(
                    body: S.of(context).PleaseFillFields, isSucess: false);
              }
            },
          ),
        ],
      ),
    );
  }
}
