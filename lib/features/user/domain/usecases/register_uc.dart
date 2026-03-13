import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../repository/base_user_repo.dart';

class RegisterUc extends BaseUseCase<void, RegisterParameters> {
  final BaseUserRepo baseUserRepo;

  RegisterUc(this.baseUserRepo);

  @override
  Future<Either<Failure, void>> call(RegisterParameters parameters) async {
    return await baseUserRepo.register(parameters);
  }
}

class RegisterParameters extends Equatable {
  final String email;
  final String name;
  final String phone;
  final int cityID;
  final String? image;
  final String password;
  final String confPassword;

  const RegisterParameters(
      {required this.email,
      required this.name,
      required this.phone,
      required this.cityID,
      this.image,
      required this.password,
      required this.confPassword});

  @override
  List<Object?> get props =>
      [email, name, phone, cityID, image, password, confPassword];
}
