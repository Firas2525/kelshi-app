import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';

class RowImageTextPharmacyCard extends StatelessWidget {
  const RowImageTextPharmacyCard(
      {super.key,
      required this.image,
      required this.text,
      required this.color});

  final String image;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          image,
          height: 16,
          width: 16,
          color: color == AppColors.primary ? color :isLight?Colors.black: null,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
                fontSize: 8,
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
