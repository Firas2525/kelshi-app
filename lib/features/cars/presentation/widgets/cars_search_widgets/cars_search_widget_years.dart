import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';

import '../../../../../configs/app_colors.dart';

class CarsSearchWidgetYears extends StatelessWidget {
  const CarsSearchWidgetYears(
      {super.key,
      required this.onYearChanged,
      this.yearIndex,
      required this.years});
  final Function(int index) onYearChanged;
  final List<CarYearModel> years;
  final int? yearIndex;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;

    return Container(
      height: 35,
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: List.generate(
          years.length,
          (index) => InkWell(
            onTap: () {
              onYearChanged(index);
            },
            child: Container(
              margin: EdgeInsets.only(right: 10),
              padding: EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: yearIndex == index
                    ? AppColors.primary
                    : isLight
                        ? Colors.white
                        : Colors.white12,
              ),
              child: Center(
                child: Text(
                    '${years[index].year.toString()} (${years[index].count.toString()})',
                    textAlign: TextAlign.center,
                    style: AppFontStyle(
                            fontSize: 15,
                            color: yearIndex == index ? Colors.white : null)
                        .getFontStyle()),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
