import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';

class SeatWidget extends StatelessWidget {
  const SeatWidget(
      {super.key,
      required this.index,
      required this.selected,
      required this.booked});

  final int index;
  final bool selected;
  final bool booked;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        boxShadow: selected
            ? []
            : booked
                ? [
                    BoxShadow(
                        offset: Offset(0, 4),
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 4)
                  ]
                : [],
        color: selected
            ? AppColors.redColor
            : booked
                ? AppColors.greenColor
                : AppColors.available2Color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          "$index",
          style: TextStyle(
              color: selected
                  ? Colors.white
                  : booked
                      ? Colors.white
                      : Colors.black,
              fontSize: 18),
        ),
      ),
    );
  }
}
