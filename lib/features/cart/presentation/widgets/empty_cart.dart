import 'package:flutter/material.dart';

import '../../../../configs/app_colors.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          ImgAsset.IllustrationImage,
        ),
        const SizedBox(height: 4),
        Text(
          S.of(context).YourCartIsEmpty,
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: isLight ? Colors.black : Colors.white),
        ),
      ],
    );
  }
}
