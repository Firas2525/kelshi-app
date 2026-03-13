import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';
import '../../../../configs/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../screens/login_scr.dart';
import '../screens/sign_up_scr.dart';

class UserWidgetAuthBottom extends StatelessWidget {
  const UserWidgetAuthBottom({super.key, required this.isLogin});
  final bool isLogin;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Padding(
        //   padding: EdgeInsets.symmetric(horizontal: 20),
        //   child: Row(
        //     children: [
        //       Expanded(
        //           child: Divider(color: isLight ? Colors.black : Colors.white)),
        //       Padding(
        //         padding: EdgeInsets.symmetric(horizontal: 8.0),
        //         child: Text(
        //           'Or Login with',
        //           style: AppFontStyle().getFontStyle(),
        //         ),
        //       ),
        //       Expanded(
        //           child: Divider(color: isLight ? Colors.black : Colors.white)),
        //     ],
        //   ),
        // ),
        // const SizedBox(height: 16),
        // Padding(
        //   padding: EdgeInsets.symmetric(horizontal: 20),
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //     children: [
        //       Expanded(
        //         child: Container(
        //           height: 55,
        //           decoration: BoxDecoration(
        //               color: Colors.white,
        //               borderRadius: BorderRadius.circular(10)),
        //           child: Center(child: const FaIcon(FontAwesomeIcons.facebook)),
        //         ),
        //       ),
        //       SizedBox(width: 10),
        //       Expanded(
        //         child: InkWell(
        //           onTap: () async {
        //             final data = await GFunSocial.signInWithGoogle();
        //             log('GOOGLE: $data');
        //           },
        //           child: Container(
        //             height: 55,
        //             decoration: BoxDecoration(
        //                 color: Colors.white,
        //                 borderRadius: BorderRadius.circular(10)),
        //             child: Center(child: const FaIcon(FontAwesomeIcons.google)),
        //           ),
        //         ),
        //       ),
        //       // SizedBox(width: 10),
        //       // Expanded(
        //       //   child: Container(
        //       //     height: 55,
        //       //     decoration: BoxDecoration(
        //       //         color: Colors.white,
        //       //         borderRadius: BorderRadius.circular(10)),
        //       //     child: Center(child: const FaIcon(FontAwesomeIcons.apple)),
        //       //   ),
        //       // ),
        //     ],
        //   ),
        // ),
        const SizedBox(height: 35),
        GestureDetector(
          onTap: () async {
            if (isLogin) {
              await Navigator.pushReplacementNamed(context, SignUpScr.route);
            } else {
              await Navigator.pushReplacementNamed(context, LoginScr.route);
            }
          },
          child: Text.rich(
            TextSpan(
              text: isLogin
                  ? S.of(context).DontHaveAccount
                  : S.of(context).AlreadyHaveAccount,
              style: AppFontStyle().getFontStyle(),
              children: [
                TextSpan(
                  text:
                      isLogin ? S.of(context).RegisterNow : S.of(context).Login,
                  style: TextStyle(color: AppColors.primary),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
