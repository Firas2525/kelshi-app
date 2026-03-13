import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';

class RowImageTextClinicCard extends StatelessWidget {
  const RowImageTextClinicCard(
      {super.key,
      required this.image,
      required this.text,
      required this.color,  this.fromSearch=false});

  final String image;
  final String text;
  final Color color;
  final bool fromSearch;
  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          image,
          height:fromSearch?24: 16,
          width: fromSearch?24:16,
          color: color == AppColors.primary ? color :isLight?Colors.black: null,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
                fontSize: fromSearch?12:8,
                fontWeight: FontWeight.w400,
                color: color == AppColors.primary
                    ? color
                    :isLight?Colors.black.withOpacity(0.7): Colors.white.withOpacity(0.7)),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
