import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/presentation/widgets/clinics_widgets/row_image_text_clinic_card.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_functions/g_fun_subStr.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class ClinicBottom extends StatelessWidget {
  const ClinicBottom(
      {super.key, required this.fromSearch, required this.clinic});

  final bool fromSearch;
  final ClinicModel clinic;

  @override
  Widget build(BuildContext context) {
    print(clinic.closedDates[0]);
    final isLight = ThemeControllerProvider.of(context).isLight;
    // try to get current user coords from ProfileBloc
    final profile =
        context.select((ProfileBloc bloc) => bloc.state.profileModel);
    final userLat = double.tryParse(profile.lat ?? '');
    final userLng = double.tryParse(profile.lng ?? '');
    String distanceText() {
      final clinicLat = double.tryParse(clinic.lat);
      final clinicLng = double.tryParse(clinic.lng);
      if (userLat == null ||
          userLng == null ||
          clinicLat == null ||
          clinicLng == null) {
        return "";
      }
      final d = _distanceBetween(userLat, userLng, clinicLat, clinicLng);
      if (d < 1) return "${(d * 1000).toStringAsFixed(0)} m"; // meters
      return "${d.toStringAsFixed(2)} km";
    }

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
                  clinic.name,
                  style: TextStyle(
                      fontSize: fromSearch?18: 12,
                      fontWeight: FontWeight.w400,
                      color: isLight ? Colors.black : Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              clinic.distance!=""?Row(
                children: [
                  Image.asset(
                    ImgAsset.routingIcon,
                    height: fromSearch?26:16,
                    width: fromSearch?26:16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    clinic.distance,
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
          RowImageTextClinicCard(
              image: ImgAsset.locationIcon,
              text: clinic.address.toString().replaceAll('&nbsp', ' ').replaceAll("</p>", '').replaceAll('<p>', '').replaceAll(';', '').replaceAll('\n', ' '),
              color: Colors.white,
              fromSearch: fromSearch),
          const SizedBox(height: 5),
          RowImageTextClinicCard(
              image: ImgAsset.clockImage,
              text: clinic.workingTimes
                      .where((element) =>
                          element.day.toString().toLowerCase() ==
                          dayName.toLowerCase())
                      .toList()
                      .isEmpty
                  ? ""
                  : clinic.workingTimes
                  .where(
                    (element) =>
                element.day.toString().toLowerCase() ==
                    dayName.toLowerCase(),
              )
                  .toList()
                  .first
                  .isClosed==1?S.of(context).close:
              S.of(context).from+""" ${
                  firstNChars(
                  clinic.workingTimes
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
                      clinic.workingTimes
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
              fromSearch: fromSearch),
          const SizedBox(height: 5),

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
