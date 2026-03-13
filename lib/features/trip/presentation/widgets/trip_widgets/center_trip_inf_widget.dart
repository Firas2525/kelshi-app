import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class CenterTripInfWidget extends StatelessWidget {
  const CenterTripInfWidget(
      {super.key,
      required this.startDate,
      required this.endDate,
      required this.isBus, required this.trip});

  final String startDate;
  final String endDate;
  final bool isBus;
  final TripModel trip;

  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(startDate,
                  style: GoogleFonts.roboto(
                    color: isLight?Colors.black:Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  )),
              Text(trip.route.fromCity.name,
                  style: GoogleFonts.roboto(
                    color: isLight?Colors.black:Colors.white,
                    fontWeight: FontWeight.w400,
                    fontSize: 10,
                  )),
            ],
          ),
          Column(
            children: [
              Image(
                image: AssetImage(
                    isBus ? ImgAsset.busGroupIcon : ImgAsset.carGroupIcon),
                color: AppColors.primary,
                height: 30,
                width: 90,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(endDate,
                  style: GoogleFonts.roboto(
                    color: isLight?Colors.black:Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  )),
              Text(trip.route.toCity.name,
                  style: GoogleFonts.roboto(
                    color: isLight?Colors.black:Colors.white,
                    fontWeight: FontWeight.w400,
                    fontSize: 10,
                  )),
            ],
          ),
        ],
      ),
    );
  }
}
