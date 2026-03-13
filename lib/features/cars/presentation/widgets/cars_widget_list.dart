import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/general_widgets/g_widget_infinit_list.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';

import '../../../../generated/l10n.dart';
import 'car_widget_card.dart';

class CarsWidgetList extends StatelessWidget {
  const CarsWidgetList(
      {super.key, required this.cars, required this.isLoading});
  final List<CarModel> cars;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return cars.isEmpty && !isLoading
        ? Center(
            child: Text(S.of(context).no_Cars_yet,
                style: AppFontStyle().getFontStyle()))
        : GWidgetInfinteList(
            onEnd: () {},
            isLoading: isLoading,
            items: List.generate(
              cars.length,
              (index) {
                return CarListingCard(
                  width: 360,
                  carModel: cars[index],
                );
              },
            ),
            isEnd: true,
            isScroll: true);
  }
}
