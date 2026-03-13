import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../configs/app_colors.dart';

class SelectItem extends StatelessWidget {
  const SelectItem(
      {super.key,
      required this.text,
      required this.isChosen,
      required this.imgPath,
      required this.function});

  final String text;
  final bool isChosen;
  final String imgPath;
  final Function function;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return InkWell(
      onTap: () {
        function();
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 3),
        decoration: BoxDecoration(
          color: isChosen ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              key: ValueKey<bool>(isChosen),
              image: AssetImage(imgPath),
              color: isChosen ? Colors.white : Colors.black,
              height: 25,
              width: 25,
            ),
            Container(
              width: 5,
            ),
            Text(text,
                style: GoogleFonts.roboto(
                  color: !isChosen ? Colors.black : Colors.white,
                  fontSize: 12.5,
                )),
          ],
        ),
      ),
    );
  }
}
