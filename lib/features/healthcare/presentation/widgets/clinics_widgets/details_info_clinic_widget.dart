import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_functions/g_fun_subStr.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/clinic_model.dart';
import '../../../data/models/doctor_model.dart';
import '../../screens/clinic_info_scr.dart';

class DetailsInfoClinicWidget extends StatelessWidget {
  const DetailsInfoClinicWidget({super.key, this.doctor, this.clinic});

  final ClinicModel? clinic;
  final DoctorModel? doctor;

  @override
  Widget build(BuildContext context) {
    String dayName = "";
    final now = DateTime.now();
    dayName = DateFormat('EEEE', 'en').format(now);
    return Column(
      children: [
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: borderPharColor.withValues(alpha: 0.5),
            )),
        SizedBox(
          height: 5,
        ),
        Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  ImgAsset.locationIcon,
                  color: AppColors.primary,
                  height: 24,
                  width: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    clinic == null
                        ? doctor!.address
                            .toString()
                            .replaceAll('&nbsp', '')
                            .replaceAll("</p>", '')
                            .replaceAll('<p>', '')
                            .replaceAll(';', '')
                        : clinic!.address
                            .toString()
                            .replaceAll('&nbsp', '')
                            .replaceAll('\n', ' ')
                            .replaceAll("</p>", '')
                            .replaceAll('<p>', '')
                            .replaceAll(';', ''),
                    style: TextStyle(
                      fontSize: 12,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.primary,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary,
                    ),
                    softWrap: true,
                    maxLines: null, // يسمح بعدد غير محدود من الأسطر
                  ),
                ),
              ],
            )),
        SizedBox(
          height: 5,
        ),
        Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  ImgAsset.clockImage,
                  height: 24,
                  width: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    clinic == null
                        ? doctor!.timeInfo
                        : clinic!.workingTimes
                                .where((element) =>
                                    element.day.toString().toLowerCase() ==
                                    dayName.toLowerCase())
                                .toList()
                                .isEmpty
                            ? ""
                            : clinic?.workingTimes
                                        .where(
                                          (element) =>
                                              element.day
                                                  .toString()
                                                  .toLowerCase() ==
                                              dayName.toLowerCase(),
                                        )
                                        .toList()
                                        .first
                                        .isClosed ==
                                    1
                                ? S.of(context).closed
                                : """${S.of(context).from} ${firstNChars(clinic?.workingTimes.where(
                                      (element) =>
                                          element.day
                                              .toString()
                                              .toLowerCase() ==
                                          dayName.toLowerCase(),
                                    ).toList().first.startTime.toString(), 5)} ${S.of(context).to} ${firstNChars(clinic?.workingTimes.where(
                                      (element) =>
                                          element.day
                                              .toString()
                                              .toLowerCase() ==
                                          dayName.toLowerCase(),
                                    ).toList().first.endTime.toString(), 5)}""",
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            )),
        SizedBox(
          height: 5,
        ),
      ],
    );
  }
}
