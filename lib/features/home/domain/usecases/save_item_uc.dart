import 'package:either_dart/either.dart';
import 'package:equatable/equatable.dart';
import 'package:super_app/core/network/error/failure.dart';

import '../../../../core/usecase/base_use_case.dart';
import '../../data/models/prop_model/prop_model.dart';
import '../../data/models/saved_model.dart';
import '../repository/base_home_repo.dart';

class SaveItemUc extends BaseUseCase<SavedModel, SaveItemParameters> {
  final BaseHomeRepo baseHomeRepo;

  SaveItemUc(this.baseHomeRepo);

  @override
  Future<Either<Failure, SavedModel>> call(
      SaveItemParameters parameters) async {
    return await baseHomeRepo.saveItem(parameters);
  }
}

class SaveItemParameters extends Equatable {
  final int propertyID;
  final bool isRadiology;
  final bool isLaboratory;
  final bool isCategory;
  final bool isDoctor;
  const SaveItemParameters({required this.propertyID,this.isCategory=true,
    this.isDoctor=false, this.isLaboratory=false ,this.isRadiology=false});
  Map<String, String> toFileds() {

    return
      isRadiology==true?
    {
      'radiology_id': "$propertyID",
    }:
      isLaboratory==true?
    {
    }:isCategory==true?
    {
      'property_id': "$propertyID",
    }:
      isDoctor?
      {
        'doctor_id': "$propertyID",
      }:
      {
      'business_id': "$propertyID",
    };
  }
  @override
  List<Object?> get props => [propertyID,isCategory];
}
