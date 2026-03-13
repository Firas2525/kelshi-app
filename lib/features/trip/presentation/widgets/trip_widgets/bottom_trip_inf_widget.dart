import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/configs/app_colors.dart';

import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class BottomTripInfWidget extends StatelessWidget {
  const BottomTripInfWidget(
      {super.key, required this.availableSeats, required this.price});

  final int? availableSeats;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          availableSeats != null
              ? Row(
                  children: [
                    Image(
                      image: AssetImage(ImgAsset.peopleIcon),
                      color: AppColors.textColor,
                      height: 25,
                      width: 25,
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text("${S.of(context).availableSeats} : $availableSeats",
                        style: GoogleFonts.roboto(
                          color: AppColors.textColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 10,
                        ))
                  ],
                )
              : Container(),
          Text("$price" ,
              style: GoogleFonts.roboto(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              )),
        ],
      ),
    ));
  }
}
