import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';
import 'package:super_app/core/general_widgets/g_widget_infinit_list.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_clinics_uc.dart';
import 'package:super_app/features/healthcare/presentation/controller/healthcare_bloc.dart';
import 'package:super_app/features/healthcare/presentation/screens/clinic_info_scr.dart';
import '../../../../start/presentation/widgets/healthcare_start_details.dart';
import 'clinic_details.dart';

class ClinicsCards extends StatelessWidget {
  const ClinicsCards({super.key, required this.clinics});

  final List<ClinicModel> clinics;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 325,
      child:  ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: clinics.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => ClinicInfoScr(
                    id: int.parse(
                      clinics[index].id.toString(),
                    ),
                    clinic: null,
                  )));
             /* Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => ClinicInfoScr(clinic: clinics[index]),
              ));*/
            },
            child: HealthcareStartDetails(clinic: clinics[index]),
          );
        },
      ),
    );
  }
}
