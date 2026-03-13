import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/features/healthcare/presentation/widgets/pharmacies_widgets/row_image_text_pharmacy_card.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_functions/g_fun_subStr.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/pharmacy_model.dart';

class PharmacyBottom extends StatelessWidget {
  const PharmacyBottom(
      {super.key, required this.pharmacy, required this.fromSearch});

  final PharmacyModel pharmacy;
  final bool fromSearch;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    // try to get current user coords from ProfileBloc

    String dayName = "";
    final now = DateTime.now();
    dayName = DateFormat('EEEE', 'en').format(now);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  pharmacy.name,
                  style: TextStyle(
                      fontSize: fromSearch?18: 12,
                      fontWeight: FontWeight.w400,
                      color: isLight ? Colors.black : Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              pharmacy.distance!=""?Row(
                children: [
                  Image.asset(
                    ImgAsset.routingIcon,
                    height: fromSearch?26:16,
                    width: fromSearch?26:16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    pharmacy.distance,
                    style: TextStyle(
                        fontSize:fromSearch?15: 8,
                        fontWeight: FontWeight.w400,
                        color: isLight
                            ? Colors.black.withOpacity(0.7)
                            : Colors.white.withOpacity(0.7)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ):Container(),
            ],
          ),
          const SizedBox(height: 5),
          RowImageTextPharmacyCard(
            image: ImgAsset.locationIcon,
            text: pharmacy.address.toString().replaceAll('&nbsp', ' ').replaceAll('\n', ' ').replaceAll("</p>", '').replaceAll('<p>', '').replaceAll(';', ''),
            color: Colors.white,
          ),
          const SizedBox(height: 5),
          RowImageTextPharmacyCard(
            image: ImgAsset.clockImage,
            text:  pharmacy.workingTimes
                .where((element) =>
            element.day.toString().toLowerCase() ==
                dayName.toLowerCase())
                .toList()
                .isEmpty
                ? ""
                : pharmacy.workingTimes
                .where(
                  (element) =>
              element.day.toString().toLowerCase() ==
                  dayName.toLowerCase(),
            )
                .toList()
                .first
                .isClosed==1?S.of(context).close:S.of(context).from+""" ${
                firstNChars(
                pharmacy.workingTimes
                .where(
                  (element) =>
              element.day.toString().toLowerCase() ==
                  dayName.toLowerCase(),
            )
                .toList()
                .first
                .startTime.toString(),5)} """ + S.of(context).to +
                """ ${
                    firstNChars(
                    pharmacy.workingTimes
                    .where(
                      (element) =>
                  element.day.toString().toLowerCase() ==
                      dayName.toLowerCase(),
                )
                    .toList()
                    .first
                    .endTime.toString(),5)}"""
                ??
                "",
            color: AppColors.primary,
          ),
          SizedBox(height: 5,)
        ],
      ),
    );
  }

  double _distanceBetween(double lat1, double lon1, double lat2, double lon2) {
    const R = 6371;
    final dLat = _deg2rad(lat2 - lat1);
    final dLon = _deg2rad(lon2 - lon1);
    final a = (sin(dLat / 2) * sin(dLat / 2)) +
        cos(_deg2rad(lat1)) *
            cos(_deg2rad(lat2)) *
            (sin(dLon / 2) * sin(dLon / 2));
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _deg2rad(double deg) => deg * (pi / 180);
}
