import 'package:flutter/material.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';

import '../../../../../configs/app_colors.dart';
import '../../../data/models/clinic_model.dart';
import 'column_clinic_inf_widget.dart';
class ClinicInfoWidget extends StatelessWidget {
  const ClinicInfoWidget({super.key,  this.clinic, this.doctor});

  final ClinicModel? clinic;
  final DoctorModel? doctor;

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isLight ? Colors.grey.withValues(alpha: 0.1) : Colors.white12,
          border: Border.all(
              color: isLight
                  ? Colors.grey.withValues(alpha: 0.5)
                  : Colors.white24)),
      child: ColumnClinicInfWidget(
        clinic: clinic,
        doctor:doctor
      ),
    );
  }
}