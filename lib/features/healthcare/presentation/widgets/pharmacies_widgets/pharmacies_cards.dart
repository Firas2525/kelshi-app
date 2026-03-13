import 'package:flutter/material.dart';
import 'package:super_app/features/healthcare/presentation/widgets/pharmacies_widgets/pharmacy_details.dart';
import '../../../../start/presentation/widgets/healthcare_start_details.dart';
import '../../../data/models/pharmacy_model.dart';
import '../../screens/pharmacy_info_scr.dart';

class PharmaciesCards extends StatelessWidget {
  const PharmaciesCards({super.key, required this.pharmacies});

  final List<PharmacyModel> pharmacies;

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 325,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: pharmacies.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => PharmacyInfoScr(
                      id: int.parse(
                          pharmacies[index].id.toString(),
                      ))));/*
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) {
                  return PharmacyInfoScr(pharmacy: pharmacies[index]);
                },
              ));*/
            },
            child: HealthcareStartDetails(pharmacy: pharmacies[index]),
          );
        },
      ),
    );
  }
}
