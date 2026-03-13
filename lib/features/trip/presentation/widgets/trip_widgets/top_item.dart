import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../app.dart';
import '../../../../../configs/app_colors.dart';

class TopItem extends StatelessWidget {
  const TopItem(
      {super.key,
      required this.text,
      required this.isChosen,
      required this.imgPath});

  final String text;
  final bool isChosen;
  final String imgPath;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: () {},
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        height: 65,
        decoration: BoxDecoration(
          color: isChosen
              ? (isLight
                  ? AppColors.primary
                  : Theme.of(context).scaffoldBackgroundColor)
              : Colors.white.withValues(alpha: 0.24),
          border: isChosen && isLight
              ? null
              : Border(
                  top: BorderSide(
                      color: isLight ? Colors.white : AppColors.primary,
                      width: 0.29),
                  left: BorderSide(
                      color: isLight ? Colors.white : AppColors.primary,
                      width: 0.29),
                  right: BorderSide(
                      color: isLight ? Colors.white : AppColors.primary,
                      width: 0.29),
                ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Image(
                    key: ValueKey<bool>(isChosen),
                    image: AssetImage(imgPath),
                    color: isChosen
                        ? ThemeControllerProvider.of(
                                    App.scaffoldMessengerKey.currentContext!)
                                .isLight
                            ? Colors.white
                            : AppColors.primary
                        : Colors.white,
                    height: 25,
                    width: 25,
                  ),
                ),
                const SizedBox(height: 4),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 300),
                  style: GoogleFonts.roboto(
                    color: isChosen ? AppColors.primary : Colors.white,
                    fontSize: 12.5,
                  ),
                  child: Text(text,
                      style: TextStyle(
                          color: isChosen && isLight ? Colors.white : null)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
