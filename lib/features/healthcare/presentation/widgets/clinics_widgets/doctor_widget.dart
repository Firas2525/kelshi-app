import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../data/models/doctor_model.dart';

class DoctorWidget extends StatelessWidget {
  const DoctorWidget({super.key, required this.doctor});

  final DoctorModel doctor;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Container(
          height: 86,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color:
                  isLight ? Colors.grey.withValues(alpha: 0.1) : Colors.white12,
              border: Border.all(
                  color: isLight
                      ? Colors.grey.withValues(alpha: 0.5)
                      : Colors.white24)),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25,
              ),
              SizedBox(
                width: 20,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(doctor.name,
                        style: AppFontStyle(
                                fontWeight: FontWeight.w400, fontSize: 16)
                            .getFontStyle()),
                    Text(
                      doctor.description.toString()
                          .replaceAll('&nbsp', ' ').replaceAll('\n', ' ')
                          .replaceAll(';', ''),
                      style: AppFontStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 10,
                      ).getFontStyle(),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
