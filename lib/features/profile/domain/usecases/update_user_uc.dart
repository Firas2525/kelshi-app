import 'package:either_dart/src/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/profile/data/models/profile_model/profile_model.dart';
import 'package:super_app/features/profile/domain/repository/base_profile_repo.dart';

class UpdateUserUc extends BaseUseCase<ProfileModel, UpdateUserParameters> {
  final BaseProfileRepo baseProfileRepo;
  UpdateUserUc(this.baseProfileRepo);

  @override
  Future<Either<Failure, ProfileModel>> call(
      UpdateUserParameters parameters) async {
    return await baseProfileRepo.updateUser(parameters);
  }
}

class UpdateUserParameters {
  final String email;
  final String name;
  final String phone;
  final String cityId;
  final String languageId;
  final String? imagePath;

  UpdateUserParameters(
      {required this.email,
      required this.name,
      required this.phone,
      required this.cityId,
      required this.languageId,
      this.imagePath});

  Map<String, String> toFileds() => {
        'email': email,
        'name': name,
        'phone': phone,
        'city_id': cityId.toString(),
        'language_id': languageId.toString(),
      };
}
