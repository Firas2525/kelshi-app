import 'package:equatable/equatable.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/hospital_model.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';
import 'package:super_app/features/healthcare/data/models/radiology_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/property/data/models/prop_detail_model/property.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';

class SearchModel extends Equatable {
  final List<PropModel> propertyList;
  final List<DoctorModel> doctorList;
  final List<DoctorModel> nurseList;
  final List<SalonModel> salonList;
  final List<ClinicModel> clinicList;
  final List<PharmacyModel> pharmacyList;
  final List<Hospital> hospitalList;
  final List<LaboratoryModel> laboratoryList;
  final List<RadiologyModel> radiologyList;
  final List<CarModel> carList;
  final List<GModelService> homeServiceList;

  const SearchModel({
    required this.propertyList,
    required this.doctorList,
    required this.nurseList,
    required this.salonList,
    required this.clinicList,
    required this.pharmacyList,
    required this.hospitalList,
    required this.carList,
    required this.radiologyList,
    required this.laboratoryList,
    required this.homeServiceList,
  });

  factory SearchModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? {};

    return SearchModel(
      propertyList:data['properties']!=null? (data['properties']['data'] as List? ?? [])
          .map((e) => PropModel.fromJson(e))
          .toList():[],
      radiologyList: (data['radiologies']['data'] as List? ?? [])
          .map((e) => RadiologyModel.fromJson(e))
          .toList(),
      laboratoryList: (data['laboratories']['data'] as List? ?? [])
          .map((e) => LaboratoryModel.fromJson(e))
          .toList(),

      doctorList: (data['doctors']['data'] as List? ?? [])
          .map((e) => DoctorModel.fromJson(e))
          .toList(),

      nurseList: (data['nurses']['data'] as List? ?? [])
          .map((e) => DoctorModel.fromJson(e))
          .toList(),

      salonList: data['salon']!=null?(data['salon']['data'] as List? ?? [])
          .map((e) => SalonModel.fromJson(e))
          .toList():[],

      clinicList: (data['clinic']['data'] as List? ?? [])
          .map((e) => ClinicModel.fromJson(e))
          .toList(),

      pharmacyList: (data['pharmacy']['data'] as List? ?? [])
          .map((e) => PharmacyModel.fromJson(e))
          .toList(),

      hospitalList: (data['hospitals']['data'] as List? ?? [])
          .map((e) => Hospital.fromJson(e))
          .toList(),

      carList: data['car']!=null?(data['car']['data'] as List? ?? [])
          .map((e) => CarModel.fromJson(e))
          .toList():[],

      homeServiceList:data['home_services']!=null? (data['home_services']['data'] as List? ?? [])
          .map((e) => GModelService.fromJson(e))
          .toList():[],
    );
  }

  @override
  List<Object?> get props => [
    propertyList,
    doctorList,
    nurseList,
    salonList,
    clinicList,
    laboratoryList,
    radiologyList,
    pharmacyList,
    hospitalList,
    carList,
    homeServiceList,
  ];
}
