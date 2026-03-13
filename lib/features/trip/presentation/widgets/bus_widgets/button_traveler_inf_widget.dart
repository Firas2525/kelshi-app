import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../configs/app_colors.dart';

class ButtonTravelerInfWidget extends StatelessWidget {
  const ButtonTravelerInfWidget(
      {super.key,
      required this.function,
      required this.text,
      required this.image});

  final Function function;
  final String text;
  final String image;

  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return GestureDetector(
      onTap: () {
        function();
      },
      child: Container(
        height: 63,
        decoration: BoxDecoration(
            color:isLight ? Colors.white : Colors.white12, borderRadius: BorderRadius.circular(10)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: AppColors.redColor.withOpacity(0.2)),
                  child: Center(
                    child: Image(
                      image: AssetImage(image),
                      color: AppColors.redColor,
                      height: 25,
                      width: 25,
                    ),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(text,
                    style: GoogleFonts.roboto(
                      color: isLight?Colors.black:Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    )),
              ],
            ),
            SizedBox(
              height: 32,
              width: 67,
              child: Center(
                  child: Icon(
                Icons.arrow_forward_ios,
                size: 14,
              )),
            )
          ],
        ),
      ),
    );
  }
}
