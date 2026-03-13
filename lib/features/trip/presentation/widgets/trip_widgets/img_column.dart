import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../core/utils/assets_manager.dart';

class ImgColumn extends StatelessWidget {
  const ImgColumn({super.key, required this.isBus});
  final bool isBus;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("",
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            )),
        Image(
          image:
              AssetImage(isBus ? ImgAsset.busGroupIcon : ImgAsset.carGroupIcon),
          color: Colors.white,
          height: 70,
          width: 150,
        ),
      ],
    );
  }
}
