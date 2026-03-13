import 'package:flutter/material.dart';

import '../../../../configs/app_colors.dart';
class FeildTitleWidget extends StatelessWidget {
  const FeildTitleWidget({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return Text(
      text,
      style: TextStyle(
          fontSize: 12, fontWeight: FontWeight.w400, color:isLight?Colors.black: Colors.white),
    );
  }
}