import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/configs/app_colors.dart';

import '../../../../../app.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class HomeWidgetTopFilter extends StatelessWidget {
  const HomeWidgetTopFilter({
    super.key,
    required this.chosenIndex,
    required this.onPress,
  });

  final int chosenIndex;
  final Function(int index) onPress;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        FilterWidget(
            imgPath: ImgAsset.propertiesIcon,
            text: S.of(context).Properties,
            isChosen: chosenIndex == 0,
            onPress: () {
              onPress(0);
            }),
        SizedBox(width: 8),
        FilterWidget(
            imgPath: ImgAsset.pharmaciesIcon,
            text: S.of(context).Pharmacies,
            isChosen: chosenIndex == 1,
            isDisable: true,
            onPress: () {
              onPress(1);
            }),
        SizedBox(width: 8),
        FilterWidget(
            imgPath: ImgAsset.clinicsIcon,
            text: S.of(context).Clinics,
            isChosen: chosenIndex == 2,
            isDisable: true,
            onPress: () {
              onPress(2);
            }),
        SizedBox(width: 8),
        FilterWidget(
            imgPath: ImgAsset.salonsIcon,
            text: S.of(context).Salons,
            isChosen: chosenIndex == 3,
            isDisable: true,
            onPress: () {
              onPress(3);
            }),
      ],
    );
  }
}

class FilterWidget extends StatelessWidget {
  const FilterWidget(
      {super.key,
      required this.imgPath,
      required this.text,
      required this.isChosen,
      required this.onPress,
      this.isDisable = false});
  final String imgPath;
  final String text;
  final bool isChosen;
  final bool isDisable;
  final Function() onPress;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Expanded(
      child: InkWell(
        onTap: onPress,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          height: isChosen ? 85 : 65,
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
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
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
              if (isDisable)
                Container(
                  decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.68),
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(15))),
                ),
              if (isDisable)
                Text('Comming Soon',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: AppColors.primary.withValues(alpha: 0.69)))
            ],
          ),
        ),
      ),
    );
  }
}
