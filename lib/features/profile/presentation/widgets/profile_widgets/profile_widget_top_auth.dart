import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../generated/l10n.dart';

class AuthHeaderButtons extends StatelessWidget {
  const AuthHeaderButtons({
    super.key,
    required this.onLogin,
    required this.onSignup,
  });

  final VoidCallback onLogin;
  final VoidCallback onSignup;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fgOnPrimary = Colors.white;
    final outlineColor = isDark
        ? Colors.white.withValues(alpha: 0.28)
        : Colors.black.withValues(alpha: 0.12);

    return Padding(
      padding: EdgeInsets.only(),
      child: Column(
        children: [
          // Login (outlined)
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onLogin,
              icon: const Icon(Icons.login_rounded, size: 18),
              label: Text(S.of(context).Login,
                  style: AppFontStyle(fontSize: 16, color: AppColors.primary)
                      .getFontStyle()),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(color: outlineColor, width: 1.2),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onSignup,
              icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
              label: Text(S.of(context).SignUp,
                  style: AppFontStyle(fontSize: 16).getFontStyle()),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: fgOnPrimary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
                elevation: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
