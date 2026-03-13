import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';

class ReviewWidgetTotal extends StatelessWidget {
  final double avgRate; // e.g., 2.78
  final int totalReviews; // e.g., 7
  final double size;
  final Color? color;
  final Color? emptyColor;
  final TextStyle? countStyle;

  const ReviewWidgetTotal({
    super.key,
    required this.avgRate,
    required this.totalReviews,
    this.size = 18,
    this.color,
    this.emptyColor,
    this.countStyle,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.rateColor;
    final ec = emptyColor ?? Theme.of(context).disabledColor;

    final v = avgRate.clamp(0, 5).toDouble();
    final full = v.floor();
    final frac = v - full;
    final hasHalf = frac >= 0.25 && frac < 0.75; // half star range
    final extraFull = frac >= 0.75 ? 1 : 0; // round up near full

    final icons = <Widget>[];
    for (int i = 0; i < 5; i++) {
      IconData icon;
      Color iconColor = c;

      if (i < full) {
        icon = Icons.star;
      } else if (i == full && extraFull == 1) {
        icon = Icons.star;
      } else if (i == full && hasHalf) {
        icon = Icons.star_half;
      } else {
        icon = Icons.star_border;
        iconColor = ec;
      }

      icons.add(Icon(icon, size: size, color: iconColor));
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...icons,
        const SizedBox(width: 6),
        Text(
          '($totalReviews)',
          style: countStyle ?? Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
