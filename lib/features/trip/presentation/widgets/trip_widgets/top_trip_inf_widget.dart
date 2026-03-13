import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/features/property/presentation/screens/company_scr.dart';

import '../../../../../configs/app_colors.dart';
import '../../../domain/usecases/get_trips_search_uc.dart';
import '../../screens/company_scr.dart';

class TopTripInfWidget extends StatelessWidget {
  const TopTripInfWidget(
      {super.key,
      required this.image,
      required this.carType,
      required this.companyName,
      required this.companyId,
      required this.statusText,
      required this.statusColor,
      required this.parameters});

  final String image;
  final String companyName;
  final String carType;
  final String statusText;
  final int companyId;
  final Color statusColor;
  final GetTripsParameters parameters;

  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Expanded(
        child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: isLight? Colors.black:Colors.white,
                radius: 20,
                child: Center(
                  child: Image(
                    image: AssetImage(image),
                    color: isLight? Colors.white:Colors.black,
                    height: 25,
                    width: 25,
                  ),
                ),
              ),
              SizedBox(
                width: 5,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => CompanyScreen(
                          companyId: companyId,
                          parameters: parameters,
                        ),
                      ));
                    },
                    child: Text(companyName,
                        style: GoogleFonts.roboto(
                          color: isLight? Colors.black:Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        )),
                  ),
                  Text(carType,
                      style: GoogleFonts.roboto(
                        color: isLight? Colors.black:Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 10,
                      )),
                ],
              ),
            ],
          ),
          Container(
            height: 32,
            width: 67,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: statusColor.withOpacity(0.2)),
            child: Center(
              child: Text(statusText,
                  style: GoogleFonts.roboto(
                    color: statusColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 10,
                  )),
            ),
          )
        ],
      ),
    ));
  }
}
