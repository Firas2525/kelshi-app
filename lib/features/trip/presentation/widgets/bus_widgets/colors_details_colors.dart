import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../generated/l10n.dart';

class ColorsDetailsColors extends StatelessWidget {
  const ColorsDetailsColors({super.key});

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                    color: AppColors.availableColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(5)),
              ),
              SizedBox(
                width: 5,
              ),
              Text(S.of(context).available,
                  style: GoogleFonts.roboto(
                    color: isLight ? Colors.black : Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 10,
                  )),
            ],
          ),
          Row(
            children: [
              Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                    color: AppColors.redColor,
                    borderRadius: BorderRadius.circular(5)),
              ),
              SizedBox(
                width: 5,
              ),
              Text(S.of(context).selected,
                  style: GoogleFonts.roboto(
                    color: isLight ? Colors.black : Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 10,
                  )),
            ],
          ),
          Row(
            children: [
              Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                    color: AppColors.greenColor,
                    borderRadius: BorderRadius.circular(5)),
              ),
              SizedBox(
                width: 5,
              ),
              Text(S.of(context).booked,
                  style: GoogleFonts.roboto(
                    color: isLight ? Colors.black : Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 10,
                  )),
            ],
          ),
        ],
      ),
    );
  }
}
