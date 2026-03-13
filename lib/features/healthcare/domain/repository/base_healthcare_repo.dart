import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/heaalthcare_model.dart';
import 'package:super_app/features/healthcare/data/models/hospital_model.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/add_rate.dart';
import 'package:super_app/features/healthcare/domain/usecases/book_clinic.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_clinics_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors_and_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_by_id_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_pharmacies_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_by_id_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_uc.dart';
import '../../../../core/network/error/failure.dart';
import '../../data/models/laboratory_model.dart';
import '../../data/models/product_model.dart';
import '../../data/models/radiology_model.dart';
import '../usecases/get_healthcare.dart';
import '../usecases/get_hospital_by_id_uc.dart';
import '../usecases/get_products.dart';

abstract class BaseHealthcareRepo {
  Future<Either<Failure, HealthcareModel>> getHealthcare(
      GetHealthcareParameters parameters);

  Future<Either<Failure,( List<PharmacyModel>, bool)>> getPharmacies(
      GetPharmaciesParameters parameters);

  Future<Either<Failure,( List<Hospital>, bool)>> getHospitals(
      GetHospitalsParameters parameters);

  Future<Either<Failure,( List<LaboratoryModel>, bool)>> getLaboratories(
      GetLaboratoryParameters parameters);

  Future<Either<Failure,( List<RadiologyModel>, bool)>> getRadiologies(
      GetRadiologyParameters parameters);

  Future<Either<Failure,Hospital>> getHospital(
      GetHospitalParameters parameters);

  Future<Either<Failure,LaboratoryModel>> getLaboratory(
      GetLaboratoryByIdParameters parameters);

  Future<Either<Failure,RadiologyModel>> getRadiology(
      GetRadiologyByIdParameters parameters);

  Future<Either<Failure,(List<ClinicModel>, bool) >> getClinics(
      GetClinicsParameters parameters);

  Future<Either<Failure, List<DoctorModel>>> getDoctorsAndNurses(
      GetDoctorsAndNursesParameters parameters);

  Future<Either<Failure,(List<DoctorModel>, bool) >> getNurses(
      GetNursesParameters parameters);

  Future<Either<Failure,(List<DoctorModel>, bool) >> getDoctors(
      GetDoctorsParameters parameters);

  Future<Either<Failure, List<Product>>> getProducts(
      GetProductsParameters parameters);


  Future<Either<Failure, void>> bookClinic(
      BookClinicParameters parameters);

  Future<Either<Failure, void>> addReview(
      AddRateParameters parameters);
}
