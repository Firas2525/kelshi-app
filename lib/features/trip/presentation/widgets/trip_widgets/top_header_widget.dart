import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/features/trip/presentation/widgets/trip_widgets/top_item.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class TopHeaderWidget extends StatelessWidget {
  const TopHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 180,
          decoration: BoxDecoration(
              color: Colors.red,
              image: DecorationImage(
                  image: AssetImage(ImgAsset.tripImage), fit: BoxFit.cover)),
        ),
        Positioned(
          bottom: 10,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(S.of(context).tripSuitableForYou,
                        style: GoogleFonts.roboto(
                            color: AppColors.primary.withValues(alpha: 0.8),
                            fontSize: 12.9,
                            fontWeight: FontWeight.w500)),
                    SizedBox(height: 4),
                    Text(S.of(context).findYourNextTrip,
                        style: GoogleFonts.roboto(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: TopItem(
                        text: S.of(context).Properties,
                        imgPath: ImgAsset.propertyIcon,
                        isChosen: false,
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: TopItem(
                        text: S.of(context).transport,
                        imgPath: ImgAsset.busIcon,
                        isChosen: true,
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
