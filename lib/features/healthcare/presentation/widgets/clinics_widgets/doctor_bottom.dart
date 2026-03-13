import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/presentation/widgets/clinics_widgets/row_image_text_clinic_card.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';

class DoctorBottom extends StatelessWidget {
  const DoctorBottom(
      {super.key, required this.fromSearch, required this.doctor});
  final bool fromSearch;
  final DoctorModel doctor;
  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    // try to get current user coords from ProfileBloc
    final profile =
        context.select((ProfileBloc bloc) => bloc.state.profileModel);
    final userLat = double.tryParse(profile.lat ?? '');
    final userLng = double.tryParse(profile.lng ?? '');
    String distanceText() {
      final doctorLat = double.tryParse(doctor.lat);
      final doctorLng = double.tryParse(doctor.lng);
      if (userLat == null ||
          userLng == null ||
          doctorLat == null ||
          doctorLng == null) {
        return "";
      }
      final d = _distanceBetween(userLat, userLng, doctorLat, doctorLng);
      if (d < 1) return "${(d * 1000).toStringAsFixed(0)} m"; // meters
      return "${d.toStringAsFixed(2)} km";
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                doctor.name,
                style: TextStyle(
                    fontSize: fromSearch ? 18 : 12,
                    fontWeight: FontWeight.w400,
                    color: isLight ? Colors.black : Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
              Row(
                children: [
                  Image.asset(
                    ImgAsset.routingIcon,
                    height: fromSearch ? 26 : 16,
                    width: fromSearch ? 26 : 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    distanceText(),
                    style: TextStyle(
                        fontSize: fromSearch ? 15 : 8,
                        fontWeight: FontWeight.w400,
                        color: isLight
                            ? Colors.black.withOpacity(0.7)
                            : Colors.white.withOpacity(0.7)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          RowImageTextClinicCard(
              image: ImgAsset.locationIcon,
              text: doctor.address.toString().replaceAll('&nbsp', ' ').replaceAll('\n', ' ').replaceAll("</p>", '').replaceAll('<p>', '').replaceAll(';', ''),
              color: Colors.white,
              fromSearch: fromSearch),
          const SizedBox(height: 6),
          RowImageTextClinicCard(
              image: ImgAsset.clockImage,
              text: doctor.timeInfo,
              color: AppColors.primary,
              fromSearch: fromSearch),
          const SizedBox(height: 6),
          /*
          const SizedBox(height: 6),
          Row(
            children: [
              Row(
                children: List.generate(
                  5,
                  (index) {
                    return Image.asset(
                      ImgAsset.star1Icon,
                      height: 14,
                      width: 14,
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "4 (1900)",
                  style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withOpacity(0.7)),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          )*/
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
