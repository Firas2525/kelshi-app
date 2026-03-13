import 'package:flutter/material.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/clinic_model.dart';
import '../../../data/models/doctor_model.dart';
import '../../screens/clinic_info_scr.dart';
import 'details_info_clinic_widget.dart';

class ColumnClinicInfWidget extends StatefulWidget {
  const ColumnClinicInfWidget({super.key,  this.clinic,  this.doctor});

  final ClinicModel? clinic;
  final DoctorModel? doctor;

  @override
  State<ColumnClinicInfWidget> createState() => _ColumnClinicInfWidgetState();
}

class _ColumnClinicInfWidgetState extends State<ColumnClinicInfWidget> {


  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    final name = widget.clinic == null ? widget.doctor!.name : widget.clinic!.name;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 20,
        ),
        Center(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AnimatedSize(
              duration: Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              child: InkWell(

                child: Text(
                  name,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w400, color: isLight?Colors.black:Colors.white),
                  overflow: TextOverflow.visible,
                  maxLines:  null ,
                ),
              ),
            ),

          ],
        )),
        ),
        SizedBox(
          height: 10,
        ),
        DetailsInfoClinicWidget(clinic: widget.clinic,doctor: widget.doctor,),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: borderPharColor.withOpacity(0.5),
            )),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              S.of(context).Description,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isLight ? Colors.black : Colors.white),
              overflow: TextOverflow.ellipsis,
            )),
        SizedBox(
          height: 10,
        ),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              widget.clinic==null?widget.doctor!.description.toString().replaceAll('&nbsp', '').replaceAll("</p>", '').replaceAll('<p>', '').replaceAll('\n', ' ').replaceAll(';', ''):
              widget.clinic!.description.toString().replaceAll('&nbsp', '').replaceAll("</p>", '').replaceAll('<p>', '').replaceAll('\n', ' ').replaceAll(';', ''),

              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: isLight
                      ? Colors.black.withOpacity(0.6)
                      : Colors.white.withOpacity(0.6)),
            )),
        SizedBox(
          height: 20,
        ),
      ],
    );
  }
}