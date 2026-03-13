import 'package:either_dart/either.dart';
import 'package:flutter/cupertino.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import '../repository/base_healthcare_repo.dart';

class BookClinicUc extends BaseUseCase<void, BookClinicParameters > {
  final BaseHealthcareRepo baseHealthcareRepo;

  BookClinicUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, void>> call(BookClinicParameters parameters) async {
    return await baseHealthcareRepo.bookClinic(parameters);
  }
}

class BookClinicParameters {
  final String date;
  final String type;
  final String phone;
  final String email;
  final BuildContext context;
  final int doctorId;

  BookClinicParameters(this.context, {required this.type, required this.doctorId, required this.date,
    required this.phone, required this.email});

  Map<String, String> toFields() => {
    'doctor_id': "$doctorId",
    "date":date,
    "type":type,
    "phone":phone,
    "email":email,
  };
}