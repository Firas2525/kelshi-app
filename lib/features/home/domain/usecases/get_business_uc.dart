// import 'package:either_dart/either.dart';
// import 'package:equatable/equatable.dart';

// import '../../../../core/network/error/failure.dart';
// import '../../../../core/params/params_model.dart';
// import '../../../../core/usecase/base_use_case.dart';
// import '../../data/models/business_model/business_model.dart';
// import '../repository/base_start_repo.dart';

// class GetBusinessUc
//     extends BaseUseCase<List<BusinessModel>, BusinessParamters> {
//   final BaseHomeRepo baseHomeRepo;

//   GetBusinessUc(this.baseHomeRepo);

//   @override
//   Future<Either<Failure, List<BusinessModel>>> call(
//       BusinessParamters parameters) async {
//     return await baseHomeRepo.getBusiness(parameters);
//   }
// }

// class BusinessParamters extends Equatable {
//   final ParamsModel paramsModel;

//   const BusinessParamters({required this.paramsModel});

//   @override
//   List<Object?> get props => [paramsModel];
// }
