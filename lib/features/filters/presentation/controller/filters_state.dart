part of 'filters_bloc.dart';

class FiltersState extends Equatable {
  final FiltersModel filtersModel;
  final List<SubCategory> subCategories;
  final int maxDistanceForDoctor;
  final int maxDistanceForNurse;
  final int maxDistanceForPharmacy;
  final int maxDistanceForClinic;
  final List<SubCategory> healthSubCategories;
  final FiltersPickedParameters filtersPickedParameters;
  final RequestState filtersRequestState;

  const FiltersState({
    this.filtersModel = const FiltersModel(),
    this.subCategories = const [],
    this.healthSubCategories = const [],
    this.filtersPickedParameters = const FiltersPickedParameters(
        areaRange: (0, 1000),       
        nurseMaxDistance: 0,
        doctorMaxDistance: 0,
        pharmacyMaxDistance: 0,
        clinicMaxDistance: 0,
        propertyTypeIndexes: []),
    this.filtersRequestState = RequestState.loaded,
    this.maxDistanceForClinic = 0,
    this.maxDistanceForDoctor = 0,
    this.maxDistanceForNurse = 0,
    this.maxDistanceForPharmacy = 0,
  });

  FiltersState copyWith({
    FiltersModel? filtersModel,
    List<SubCategory>? subCategories,
    List<SubCategory>? healthSubCategories,
    FiltersPickedParameters? filtersPickedParameters,
    int? maxDistanceForDoctor,
    int? maxDistanceForNurse,
    int? maxDistanceForPharmacy,
    int? maxDistanceForClinic,
    RequestState? filtersRequestState,
  }) {
    return FiltersState(
      filtersModel: filtersModel ?? this.filtersModel,
      subCategories: subCategories ?? this.subCategories,
      filtersPickedParameters:
          filtersPickedParameters ?? this.filtersPickedParameters,
      healthSubCategories: healthSubCategories ?? this.healthSubCategories,
      filtersRequestState: filtersRequestState ?? this.filtersRequestState,
      maxDistanceForClinic: maxDistanceForClinic ?? this.maxDistanceForClinic,
      maxDistanceForDoctor: maxDistanceForDoctor ?? this.maxDistanceForDoctor,
      maxDistanceForNurse: maxDistanceForNurse ?? this.maxDistanceForNurse,
      maxDistanceForPharmacy:
          maxDistanceForPharmacy ?? this.maxDistanceForPharmacy,
    );
  }

  @override
  List<Object> get props => [
        filtersModel,
        subCategories,
        filtersPickedParameters,
        filtersRequestState,
        healthSubCategories,
        maxDistanceForDoctor,
        maxDistanceForNurse,
        maxDistanceForClinic,
        maxDistanceForPharmacy
      ];
}
