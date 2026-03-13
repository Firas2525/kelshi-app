import 'package:either_dart/either.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import '../../../../core/network/error/failure.dart';
import '../../../salon/data/models/salon_model/salon_model.dart';
import '../../data/models/category_model.dart';
import '../../data/models/saved_model.dart';
import '../usecases/get_salons_uc.dart';
import '../usecases/save_item_uc.dart';

abstract class BaseHomeRepo {
  Future<Either<Failure, (List<PropModel>, bool)>> getProp(
      GetPropParamters parameters);
  Future<Either<Failure, List<SalonModel>>> getSalons(
      GetSalonsParameters parameters);
  // Future<Either<Failure, List<BusinessModel>>> getBusiness(
  //     BusinessParamters parameters);
  Future<Either<Failure, SavedModel>> saveItem(
      SaveItemParameters parameters);
  Future<Either<Failure, SavedModel>> getSaveItems(
      NoParameters parameters);
  Future<Either<Failure, Map<String, List<CategoryModel>>>> getCategories(
      NoParameters parameters);
}
