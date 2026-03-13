import 'package:either_dart/either.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/start_model.dart';
import '../repository/base_start_repo.dart';

class AddProviderUc extends BaseUseCase<void, AddProviderParameters> {
  final BaseStartRepo baseStartRepo;

  AddProviderUc(this.baseStartRepo);

  @override
  Future<Either<Failure, void>> call(AddProviderParameters parameters) async {
    return await baseStartRepo.addProvider(parameters);
  }
}

class AddProviderParameters {
  final String name;
  final String companyName;
  final String email;
  final String phone;
  final String cityId;
  final String categoryId;
  final String address;

  AddProviderParameters(
      {required this.name,
      required this.companyName,
      required this.email,
      required this.phone,
      required this.cityId,
      required this.categoryId,
      required this.address});

  Map<String, String> toFields() => {
        "name": name,
        "company_name": companyName,
        "email": email,
        "phone": phone,
        "city_id": cityId,
        "category_id": categoryId,
        "address": address
      };
}
