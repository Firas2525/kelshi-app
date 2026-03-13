import 'package:flutter/material.dart';
import 'package:super_app/app.dart';

import '../../../../generated/l10n.dart';
import 'filt_widget_gover.dart';
import 'filt_widget_options.dart';
import 'filt_widget_rate.dart';

class FiltWidgetPropBody extends StatelessWidget {
  const FiltWidgetPropBody(
      {super.key,
      required this.categIndex,
      this.cityIndex,
      this.offeringTypeIndex,
      this.numOfBathrooms,
      this.numOfBedrooms,
      this.statusIndex,
      this.furnishingStatusIndex,
      this.propertyConditionIndex,
      required this.priceRange,
      required this.areaRange,
      required this.propertyTypeIndexes,
      required this.onPickedCity,
      required this.onOfferingType,
      required this.onPriceRange,
      required this.onPropTypeChanged,
      required this.onBathroomsChanged,
      required this.onBedroomsChanged,
      required this.onStatusChanged,
      required this.onFurnishingStatusChanged,
      required this.onAreaRange,
      required this.propertyConditionChanged,
      required this.offeringTypeTexts,
      required this.propertyTypeTexts,
      required this.statusTexts,
      required this.furnishingStatusTexts,
      required this.propertyConditionTexts});
  final int categIndex;
  final int? cityIndex;
  final int? offeringTypeIndex;
  final List<int> propertyTypeIndexes;
  final int? numOfBathrooms;
  final int? numOfBedrooms;
  final int? statusIndex;
  final int? furnishingStatusIndex;
  final int? propertyConditionIndex;

  final RangeValues priceRange;
  final RangeValues areaRange;

  final List<String> offeringTypeTexts;
  final List<String> propertyTypeTexts;
  final List<String> statusTexts;
  final List<String> furnishingStatusTexts;
  final List<String> propertyConditionTexts;

  final Function(int index) onPickedCity;
  final Function(int index) onOfferingType;
  final Function(RangeValues range) onPriceRange;
  final Function(int index) onPropTypeChanged;
  final Function(int index) onBathroomsChanged;
  final Function(int index) onBedroomsChanged;
  final Function(int index) onStatusChanged;
  final Function(int index) onFurnishingStatusChanged;
  final Function(RangeValues range) onAreaRange;
  final Function(int index) propertyConditionChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FiltWidgetGover(pickedIndex: cityIndex, onPicked: onPickedCity),
        if (categIndex == 0)
          Column(children: [
            FiltWidgetOptions(
                texts: offeringTypeTexts,
                title: S.of(context).OfferingType,
                pickedIndex: offeringTypeIndex,
                onPress: onOfferingType),
            FiltWidgetRate(
                title: S.of(context).PriceRange,
                min: App.propertiesPriceRange.start,
                max: App.propertiesPriceRange.end,
                range: priceRange,
                showText: '\$text',
                onRangeChanged: onPriceRange),
            FiltWidgetOptions(
                texts: propertyTypeTexts,
                title: S.of(context).PropertyTypes,
                pickedList: propertyTypeIndexes,
                onPress: onPropTypeChanged),
            FiltWidgetOptions(
                texts: [
                  '1',
                  '2',
                  '3',
                  '4',
                  '+4',
                ],
                title: S.of(context).NumberOfBathrooms,
                pickedIndex: numOfBathrooms,
                onPress: onBathroomsChanged),
            FiltWidgetOptions(
                texts: [
                  '1',
                  '2',
                  '3',
                  '4',
                  '+4',
                ],
                title: S.of(context).NumberOfBedrooms,
                pickedIndex: numOfBedrooms,
                onPress: onBedroomsChanged),
            FiltWidgetOptions(
                texts: statusTexts,
                title: S.of(context).Status,
                pickedIndex: statusIndex,
                onPress: onStatusChanged),
            FiltWidgetOptions(
                texts: furnishingStatusTexts,
                title: S.of(context).FurnishingStatus,
                pickedIndex: furnishingStatusIndex,
                onPress: onFurnishingStatusChanged),
            FiltWidgetRate(
                title: S.of(context).Area,
                min: 0,
                max: 1000,
                range: areaRange,
                showText: 'text M',
                onRangeChanged: onAreaRange),
            FiltWidgetOptions(
                texts: propertyConditionTexts,
                title: S.of(context).PropertyCondition,
                pickedIndex: propertyConditionIndex,
                onPress: propertyConditionChanged)
          ]),
      ],
    );
  }
}
