import 'package:flutter/material.dart';
import 'package:super_app/core/general_functions/g_fun_subStr.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/clinic_model.dart';
import '../../../data/models/doctor_model.dart';
import '../reviews_dialog.dart';
class ColumnClinicRateWidget extends StatelessWidget {
  const ColumnClinicRateWidget({super.key, this.clinic, this.doctor});

  final ClinicModel? clinic;
  final DoctorModel? doctor;

  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 20,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              clinic != null ?  S.of(context).ClinicRate   :  S.of(context).DoctorRate ,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isLight ? Colors.black : Colors.white),
              overflow: TextOverflow.ellipsis,
            )),
        const SizedBox(height: 8),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Row(
                children: List.generate(
                  5,
                      (index) {
                    return Image.asset(
                      ImgAsset.star1Icon,
                      color: clinic != null
                          ? clinic?.avgRate == null
                          ? isLight
                          ? Colors.black.withOpacity(0.6)
                          : Colors.white.withOpacity(0.6)
                          : clinic?.avgRate['avg_rate'] >= index + 1
                          ? null
                          : isLight
                          ? Colors.black.withOpacity(0.6)
                          : Colors.white.withOpacity(0.6)
                          : doctor?.avgRate == null
                          ? isLight
                          ? Colors.black.withOpacity(0.6)
                          : Colors.white.withOpacity(0.6)
                          : doctor?.avgRate['avg_rate'] >= index + 1
                          ? null
                          : isLight
                          ? Colors.black.withOpacity(0.6)
                          : Colors.white.withOpacity(0.6),
                      height: 26,
                      width: 26,
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      clinic != null
                          ? "${clinic?.avgRate.toString() == "null" ? 0 : first3Chars(clinic?.avgRate['avg_rate'].toString())} (${clinic?.reviews.length})"
                          : "${doctor?.avgRate.toString() == "null" ? 0 : first3Chars(doctor?.avgRate['avg_rate'].toString())} (${doctor?.reviews.length})",
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: isLight?Colors.black.withOpacity(0.7):Colors.white.withOpacity(0.7)),
                      overflow: TextOverflow.ellipsis,
                    ),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return ReviewsDialog(
                              reviews: clinic != null
                                  ? clinic!.reviews
                                  : doctor!.reviews,
                              id: clinic != null
                                  ? "${clinic!.id}"
                                  : "${doctor!.id}",
                              type: clinic != null ? "clinic" : doctor!.type ,
                            );
                          },
                        );
                      },
                      child: Text(
    S.of(context).ViewReviews
    ,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primary),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}