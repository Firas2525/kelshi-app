import 'package:either_dart/either.dart';
import 'package:super_app/core/network/error/failure.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import '../../data/models/product_model.dart';
import '../repository/base_healthcare_repo.dart';

class GetProductsUc extends BaseUseCase<List<Product>, GetProductsParameters > {
  final BaseHealthcareRepo baseHealthcareRepo;

  GetProductsUc(this.baseHealthcareRepo);

  @override
  Future<Either<Failure, List<Product>>> call(GetProductsParameters parameters) async {
    return await baseHealthcareRepo.getProducts(parameters);
  }
}

class GetProductsParameters {
  final int businessId;
  String? key;
  GetProductsParameters({required this.businessId,this.key});

  Map<String, String> toFileds() {
    return key==null?
    {
      'business_id': "$businessId",
    }:{
      'business_id': "$businessId",
      'keyword':"$key"
    };
  }
}
