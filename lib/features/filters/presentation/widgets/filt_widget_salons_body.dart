import 'package:flutter/material.dart';
import '../../../../generated/l10n.dart';
import 'filt_widget_gover.dart';
import 'filt_widget_options.dart';

class FiltWidgetSalonsBody extends StatelessWidget {
  const FiltWidgetSalonsBody(
      {super.key,
      this.cityIndex,
      required this.onPickedCity,
      required this.subCategoryTexts,
      this.subCategoriesIndex,
      required this.onSubCategoryChanged,
      required this.hideSubCategories});

  final int? cityIndex;
  final List<int>? subCategoriesIndex;
  final List<String> subCategoryTexts;
  final Function(int index) onPickedCity;
  final Function(int index) onSubCategoryChanged;
  final bool hideSubCategories;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FiltWidgetGover(pickedIndex: cityIndex, onPicked: onPickedCity),
        if (!hideSubCategories)
          FiltWidgetOptions(
              texts: subCategoryTexts,
              pickedList: subCategoriesIndex,
              title: S.of(context).chooseservicestype,
              onPress: onSubCategoryChanged),
      ],
    );
  }
}
