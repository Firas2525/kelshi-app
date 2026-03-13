import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/heaalthcare_model.dart';
import 'package:super_app/features/healthcare/data/models/hospital_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/book_clinic.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_clinics_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors_and_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_by_id_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_by_id_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_pharmacies_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_by_id_uc.dart';
import '../../../../core/network/error/exception.dart';
import '../../domain/repository/base_healthcare_repo.dart';
import '../../domain/usecases/add_rate.dart';
import '../../domain/usecases/get_healthcare.dart';
import '../../domain/usecases/get_laboratory_uc.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/get_radiology_uc.dart';
import '../datasource/healthcare_remote_data_source.dart';
import '../models/laboratory_model.dart';
import '../models/pharmacy_model.dart';
import '../models/product_model.dart';
import '../models/radiology_model.dart';

class HealthcareRepo extends BaseHealthcareRepo {
  final BaseHealthcareRemoteDataSource baseHealthcareRemoteDataSource;

  HealthcareRepo(this.baseHealthcareRemoteDataSource);



  Future<Either<Failure,( List<LaboratoryModel>, bool)>> getLaboratories(
      GetLaboratoryParameters parameters)async {
    try {
      final result =
      await baseHealthcareRemoteDataSource.getLaboratories(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  Future<Either<Failure,( List<RadiologyModel>, bool)>> getRadiologies(
      GetRadiologyParameters parameters)async {
    try {
      final result =
      await baseHealthcareRemoteDataSource.getRadiologies(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, HealthcareModel>> getHealthcare(
      GetHealthcareParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getHealthcare(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
  @override
  Future<Either<Failure, (List<Hospital>, bool)>> getHospitals(
      GetHospitalsParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getHospitals(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, Hospital>> getHospital(
      GetHospitalParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getHospital(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, LaboratoryModel>> getLaboratory(
      GetLaboratoryByIdParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getLaboratory(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, RadiologyModel>> getRadiology(
      GetRadiologyByIdParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getRadiology(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, (List<PharmacyModel>, bool)>> getPharmacies(
      GetPharmaciesParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getPharmacies(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure,(List<ClinicModel>, bool)>> getClinics(
      GetClinicsParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getClinics(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getProducts(
      GetProductsParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getProducts(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, List<DoctorModel>>> getDoctorsAndNurses(
      GetDoctorsAndNursesParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getDoctorsAndNurses(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, (List<DoctorModel>, bool)>> getNurses(
      GetNursesParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getNurses(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, (List<DoctorModel>, bool)>> getDoctors(
      GetDoctorsParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.getDoctors(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> bookClinic(
      BookClinicParameters parameters) async {
    try {
      final result =
          await baseHealthcareRemoteDataSource.bookClinic(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, void>> addReview(
      AddRateParameters parameters)async {
    try {
      final result =
      await baseHealthcareRemoteDataSource.addReview(parameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(
          ServerFailure.openFun(failure.errorMessageModel.statusMessage));
    }
  }
}
