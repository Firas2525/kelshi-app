import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/filters/presentation/controller/filters_bloc.dart';

import '../../../../app.dart';
import '../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../core/general_widgets/g_widget_services_pick.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import 'filt_widget_gover.dart';
import 'filt_widget_options.dart';
import 'filt_widget_rate.dart';

List<Map<String, dynamic>> texts = [
  {
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Pharmacies,
    'icon': ImgAsset.pharmaciesIcon,
    'type': HealthcareType.pharmacy
  },
  {
    'icon': ImgAsset.clinicsIcon,
    'type': HealthcareType.clinic,
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Clinics,
  },
  {
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Doctors,
    'icon': ImgAsset.doctorIcon,
    'type': HealthcareType.doctor
  },
  {
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Nurses,
    'icon': ImgAsset.nurseIcon,
    'type': HealthcareType.nurse
  },
  {
    'icon': ImgAsset.clinicsIcon,
    'type': HealthcareType.hospital,
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Hospitals,
  },
  {
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Laboratories,
    'icon': ImgAsset.nurseIcon,
    'type': HealthcareType.laboratory
  },
  {
    'icon': ImgAsset.clinicsIcon,
    'type': HealthcareType.radiology,
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Radiologies,
  },
];

class FiltWidgetHealthcareBody extends StatelessWidget {
  const FiltWidgetHealthcareBody(
      {super.key,
      this.cityIndex,
      required this.onPickedCity,
      required this.healthcareType,
      required this.onHealthSubCategoryIndexChanged,
      required this.subCategoryTexts,
      required this.healthcareSubCategory,
      required this.onHealthCategoryIndexChanged,
      required this.maxDistanceForPharmacy,
      required this.maxDistanceForNurse,
      required this.maxDistanceForClinic,
      required this.maxDistanceForDoctor,
      required this.onDistanceChange});

  final int? cityIndex;
  final HealthcareType? healthcareType;
  final int? healthcareSubCategory;

  final List<String> subCategoryTexts;
  final Function(int max) onDistanceChange;
  final Function(int index) onPickedCity;
  final Function(int index) onHealthSubCategoryIndexChanged;
  final Function(int index) onHealthCategoryIndexChanged;
  final int? maxDistanceForPharmacy;
  final int? maxDistanceForClinic;
  final int? maxDistanceForDoctor;
  final int? maxDistanceForNurse;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GWidgetServicesPick(
            texts: texts,
            onPress: onHealthCategoryIndexChanged,
            chosenIndex: healthcareType != null
                ? texts.indexOf(texts
                    .where((e) => e['type'] == healthcareType)
                    .toList()
                    .first)
                : -1),
        FiltWidgetGover(pickedIndex: cityIndex, onPicked: onPickedCity),
        /* healthcareType == HealthcareType.pharmacy
            ? FiltWidgetOptions(
                texts: subCategoryTexts,
                title: S.of(context).choosevisittype,
                pickedIndex: healthcareSubCategory,
                onPress: onHealthSubCategoryIndexChanged)
            : SizedBox(),*/
        healthcareType != HealthcareType.hospital &&
                healthcareType != HealthcareType.radiology &&
                healthcareType != HealthcareType.laboratory &&
                healthcareType != null
            ? BlocBuilder<FiltersBloc, FiltersState>(
                builder: (context, state) {
                  if (state.filtersRequestState == RequestState.loading) {
                    return Container();
                  } else {
                    double max = healthcareType == HealthcareType.pharmacy
                        ? state.maxDistanceForPharmacy.toDouble()
                        : healthcareType == HealthcareType.clinic
                            ? state.maxDistanceForClinic.toDouble()
                            : healthcareType == HealthcareType.doctor
                                ? state.maxDistanceForDoctor.toDouble()
                                : healthcareType == HealthcareType.nurse
                                    ? state.maxDistanceForNurse.toDouble()
                                    : 0;
                    if (max == 0) {
                      max = 200;
                    }
                    print(max);
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GWidgetDivider(),

                        const SizedBox(height: 15),
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child:
                                // 🔹 العنوان
                                Text(
                              S.of(context).DistanceRange,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            )),

                        const SizedBox(height: 15),

                        // 🔹 القيم (يسار = العظمى ، يمين = الصغرى)
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "km ${max.toInt()}",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                const Text(
                                  "km 0",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            )),

                        const SizedBox(height: 4),

                        // 🔹 السلايدر مع تحسين بصري
                        Directionality(
                            textDirection: TextDirection.ltr,
                            child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                child: SliderTheme(
                                  data: SliderTheme.of(context).copyWith(
                                    trackHeight: 3,
                                    activeTrackColor: AppColors.primary,
                                    inactiveTrackColor:
                                        AppColors.primary.withOpacity(0.2),
                                    thumbShape: const RoundSliderThumbShape(
                                      enabledThumbRadius: 8,
                                    ),
                                    overlayShape: const RoundSliderOverlayShape(
                                      overlayRadius: 16,
                                    ),
                                    valueIndicatorShape:
                                        const PaddleSliderValueIndicatorShape(),
                                    valueIndicatorTextStyle: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 12,
                                    ),
                                    showValueIndicator:
                                        ShowValueIndicator.always,
                                  ),
                                  child: Slider(
                                    value: healthcareType ==
                                                HealthcareType.pharmacy &&
                                            maxDistanceForPharmacy != null
                                        ? maxDistanceForPharmacy!.toDouble()
                                        : healthcareType ==
                                                    HealthcareType.clinic &&
                                                maxDistanceForClinic != null
                                            ? maxDistanceForClinic!.toDouble()
                                            : healthcareType ==
                                                        HealthcareType.doctor &&
                                                    maxDistanceForDoctor != null
                                                ? maxDistanceForDoctor!
                                                    .toDouble()
                                                : healthcareType ==
                                                            HealthcareType
                                                                .nurse &&
                                                        maxDistanceForNurse !=
                                                            null
                                                    ? maxDistanceForNurse!
                                                        .toDouble()
                                                    : 0,
                                    min: 0,
                                    max: max,
                                    divisions: max.toInt(),
                                    label:
                                        "${healthcareType == HealthcareType.pharmacy && maxDistanceForPharmacy != null ? maxDistanceForPharmacy!.toDouble() : healthcareType == HealthcareType.clinic && maxDistanceForClinic != null ? maxDistanceForClinic!.toDouble() : healthcareType == HealthcareType.doctor && maxDistanceForDoctor != null ? maxDistanceForDoctor!.toDouble() : healthcareType == HealthcareType.nurse && maxDistanceForNurse != null ? maxDistanceForNurse!.toDouble() : 0} km",
                                    onChanged: (value) {
                                      onDistanceChange(value.toInt());
                                    },
                                  ),
                                ))),
                      ],
                    );
                  }
                },
              )
            : Container(),
      ],
    );
  }
}
