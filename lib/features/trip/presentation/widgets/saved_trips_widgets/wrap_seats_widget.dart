import 'package:flutter/material.dart';
import 'package:super_app/configs/app_colors.dart';

class WrapSeatsWidget extends StatelessWidget {
  WrapSeatsWidget({super.key, required this.seats});

  final List<int> seats;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: GridView.builder(
          itemCount: seats.length,
          itemBuilder: (context, index) {
            return Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.greenColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  "${seats[index]}",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            );
          },
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, crossAxisSpacing: 50, mainAxisSpacing: 20),
        ));
  }
}
