import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';
import 'package:super_app/features/salon/domain/repository/base_salon_repo.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';

class BookUc extends BaseUseCase<void, BookParameters> {
  final BaseSalonRepo baseSalonRepo;

  BookUc(this.baseSalonRepo);

  @override
  Future<Either<Failure, void>> call(BookParameters parameters) async {
    return await baseSalonRepo.bookSalon(parameters);
  }
}

class BookParameters extends Equatable {
  final DateTime? date;
  final int servicesID;
  final String? email;
  final String? phoneNumber;
  final String? type;
  final String? time;
  final String? address;

  Map<String, String> toFields() {
    Map<String, String> fields = {
      'date': DateFormat('yyyy-MM-dd', 'en').format(date ?? DateTime.now()),
      'service_id': servicesID.toString(),
    };
    if (time != null) {
      fields['time'] = time!;
    }
    if (type != null) {
      fields['type'] = type!;
    }
    if (email != null) {
      fields['email'] = email!;
    }
    if (phoneNumber != null) {
      fields['phone'] = phoneNumber!;
    }
    return fields;
  }

  const BookParameters(
      {required this.date,
      required this.servicesID,
      this.time,
      this.type,
      this.email,
      this.phoneNumber,
      this.address});

  @override
  List<Object?> get props =>
      [date, servicesID, time, type, email, phoneNumber, address];
}
