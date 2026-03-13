import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';
import 'package:super_app/features/property/data/models/prop_detail_model/property.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';

class AppCategoryModel{
    final Property? property;
    final SalonModel? salon;
    final PharmacyModel? pharmacy;
    final ClinicModel? clinic;
    final DoctorModel? doctor;
    final CarModel? car;
    AppCategoryModel({this.property, this.salon, this.pharmacy, this.clinic, this.car,this.doctor});
}