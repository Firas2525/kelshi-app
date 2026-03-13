import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/core/params/params_model.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/filters/data/models/filters_model/filters_model.dart';
import 'package:super_app/features/filters/domain/usecases/get_max_distance.dart';
import 'package:super_app/features/filters/presentation/controller/filters_bloc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_healthcare.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_uc.dart';
import 'package:super_app/features/home/data/models/prop_model/sub_category.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_salons_uc.dart';
import 'package:super_app/features/home/presentation/controller/home_bloc.dart';

import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../healthcare/domain/usecases/get_clinics_uc.dart';
import '../../../healthcare/domain/usecases/get_doctors.dart';
import '../../../healthcare/domain/usecases/get_pharmacies_uc.dart';
import '../../../healthcare/presentation/controller/healthcare_bloc.dart';
import '../../domain/usecases/get_sub_categories_uc.dart';
import 'filt_widget_healthcare_body.dart';
import 'filt_widget_prop_body.dart';
import 'filt_widget_salons_body.dart';

class FiltersBody extends StatefulWidget {
  const FiltersBody(
      {super.key,
      required this.filtersModel,
      required this.isLoading,
      required this.filtersPickedParameters,
      this.onSave,
      this.onReset,
      this.onSaveAdd,
      required this.healthSubCategories,
      this.objectType = ObjectType.property,
      required this.subCategories,
      this.hideSubcategoriesSalon = false});

  final FiltersModel filtersModel;
  final List<SubCategory> subCategories;
  final List<SubCategory> healthSubCategories;
  final FiltersPickedParameters filtersPickedParameters;
  final Function(dynamic paramters)? onSave;
  final Function()? onSaveAdd;
  final Function()? onReset;
  final ObjectType objectType;
  final bool hideSubcategoriesSalon;
  final bool isLoading;

  @override
  State<FiltersBody> createState() => _FiltersBodyState();
}

class _FiltersBodyState extends State<FiltersBody> {
  List<Map<String, dynamic>> healthcareTypes = [
    {'icon': ImgAsset.pharmaciesIcon, 'type': HealthcareType.pharmacy},
    {'icon': ImgAsset.clinicsIcon, 'type': HealthcareType.clinic},
    {'icon': ImgAsset.doctorIcon, 'type': HealthcareType.doctor},
    {'icon': ImgAsset.nurseIcon, 'type': HealthcareType.nurse},
    {'icon': ImgAsset.pharmaciesIcon, 'type': HealthcareType.hospital},
    {'icon': ImgAsset.nurseIcon, 'type': HealthcareType.laboratory},
    {'icon': ImgAsset.pharmaciesIcon, 'type': HealthcareType.radiology},
  ];

  //properties
  int categIndex = 0;
  int? cityIndex;
  int? offeringTypeIndex;
  List<int> propertyTypeIndexes = [];
  int? numOfBathrooms;
  int? numOfBedrooms;
  int? statusIndex;
  int? furnishingStatusIndex;
  int? propertyConditionIndex;
  int? clinicConditionIndex;
  int? pharmacyConditionIndex;

  RangeValues priceRange = App.propertiesPriceRange;
  RangeValues areaRange = RangeValues(0, 1000);
  int? pharmacyMaxDistance = 0;
  int? clinicMaxDistance = 0;
  int? doctorMaxDistance = 0;
  int? nurseMaxDistance = 0;

  int? healthcareCategoryIndex;

  //salons
  List<int>? subCategoriesIndex;

  int? healthcareSubCategoryIndex;
  HealthcareType? healthcareType;
  int? subCategoryIndex;

  @override
  void initState() {
    if (context.read<FiltersBloc>().state.filtersModel.offeringType?.isEmpty ??
        true && widget.objectType == ObjectType.property) {
      context
          .read<FiltersBloc>()
          .add(GetFiltersEvent(noParameters: NoParameters()));
    }

    if (context.read<FiltersBloc>().state.subCategories.isEmpty &&
        widget.objectType == ObjectType.salon) {
      context.read<FiltersBloc>().add(GetSubCategoriesEvent(
          getSubCategoriesParameters:
              GetSubCategoriesParameters(categoryID: 3)));
    }

    if (context.read<FiltersBloc>().state.maxDistanceForDoctor == 0 &&
        widget.objectType == ObjectType.healthcare) {
      context.read<FiltersBloc>().add(GetMaxDistanceEvent(
          getMaxDistanceParameters: GetMaxDistanceParameters(type: "doctor")));
    }
    if (context.read<FiltersBloc>().state.maxDistanceForClinic == 0 &&
        widget.objectType == ObjectType.healthcare) {
      context.read<FiltersBloc>().add(GetMaxDistanceEvent(
          getMaxDistanceParameters: GetMaxDistanceParameters(type: "clinic")));
    }
    if (context.read<FiltersBloc>().state.maxDistanceForPharmacy == 0 &&
        widget.objectType == ObjectType.healthcare) {
      context.read<FiltersBloc>().add(GetMaxDistanceEvent(
          getMaxDistanceParameters:
              GetMaxDistanceParameters(type: "pharmacy")));
    }
    if (context.read<FiltersBloc>().state.maxDistanceForNurse == 0 &&
        widget.objectType == ObjectType.healthcare) {
      context.read<FiltersBloc>().add(GetMaxDistanceEvent(
          getMaxDistanceParameters: GetMaxDistanceParameters(type: "nurse")));
    }

    if (context.read<FiltersBloc>().state.healthSubCategories.isEmpty &&
        widget.objectType == ObjectType.healthcare) {
      context.read<FiltersBloc>().add(GetSubCategoriesEvent(
          getSubCategoriesParameters:
              GetSubCategoriesParameters(categoryID: 2)));
    }

    cityIndex = widget.filtersPickedParameters.cityIndex;
    offeringTypeIndex = widget.filtersPickedParameters.offeringTypeIndex;
    propertyTypeIndexes =
        List.from(widget.filtersPickedParameters.propertyTypeIndexes);
    numOfBathrooms = widget.filtersPickedParameters.numOfBathrooms;
    numOfBedrooms = widget.filtersPickedParameters.numOfBedrooms;
    furnishingStatusIndex =
        widget.filtersPickedParameters.furnishingStatusIndex;
    statusIndex = widget.filtersPickedParameters.statusIndex;
    propertyConditionIndex =
        widget.filtersPickedParameters.propertyConditionIndex;
    priceRange = RangeValues(
        widget.filtersPickedParameters.priceRange?.$1 ??
            App.propertiesPriceRange.start,
        widget.filtersPickedParameters.priceRange?.$2 ??
            App.propertiesPriceRange.end);
    areaRange = RangeValues(widget.filtersPickedParameters.areaRange.$1,
        widget.filtersPickedParameters.areaRange.$2);
    doctorMaxDistance = widget.filtersPickedParameters.doctorMaxDistance;
    nurseMaxDistance = widget.filtersPickedParameters.nurseMaxDistance;
    pharmacyMaxDistance = widget.filtersPickedParameters.pharmacyMaxDistance;
    clinicMaxDistance = widget.filtersPickedParameters.clinicMaxDistance;
    subCategoryIndex = widget.filtersPickedParameters.subCategoyIndex;
    subCategoriesIndex = widget.filtersPickedParameters.subCategoriesIndex;
    healthcareType = widget.filtersPickedParameters.healthcareType;
    healthcareSubCategoryIndex =
        widget.filtersPickedParameters.healthcareSubCategoryIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return GWidgetLoading(
      isLoading: widget.isLoading,
      body: SafeArea(
        bottom: true,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 40),
              Padding(
                padding: EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                        onTap: () => Navigator.pop(context),
                        child: Icon(Icons.arrow_back,
                            color: isLight ? Colors.black : Colors.white,
                            size: 22)),
                    Text(S.of(context).SearchFilters,
                        style: AppFontStyle(
                                fontSize: 15, fontWeight: FontWeight.w400)
                            .getFontStyle()),
                    SizedBox()
                  ],
                ),
              ),
              if (widget.objectType == ObjectType.property)
                FiltWidgetPropBody(
                  categIndex: categIndex,
                  priceRange: priceRange,
                  areaRange: areaRange,
                  propertyTypeIndexes: propertyTypeIndexes,
                  offeringTypeTexts: widget.filtersModel.offeringType
                          ?.map((e) => e.name ?? '')
                          .toList() ??
                      [],
                  propertyTypeTexts: widget.filtersModel.propertyType
                          ?.map((e) => e.name ?? '')
                          .toList() ??
                      [],
                  furnishingStatusTexts: widget.filtersModel.furnishingStatus
                          ?.map((e) => e.name ?? '')
                          .toList() ??
                      [],
                  propertyConditionTexts: widget.filtersModel.propertyCondition
                          ?.map((e) => e.name ?? '')
                          .toList() ??
                      [],
                  statusTexts: widget.filtersModel.status
                          ?.map((e) => e.name ?? '')
                          .toList() ??
                      [],
                  cityIndex: cityIndex,
                  furnishingStatusIndex: furnishingStatusIndex,
                  numOfBathrooms: numOfBathrooms,
                  numOfBedrooms: numOfBedrooms,
                  offeringTypeIndex: offeringTypeIndex,
                  propertyConditionIndex: propertyConditionIndex,
                  statusIndex: statusIndex,
                  onPickedCity: (index) {
                    setState(() {
                      cityIndex = index;
                    });
                  },
                  onOfferingType: (index) => setState(() {
                    offeringTypeIndex = index;
                  }),
                  onPriceRange: (range) {
                    setState(() {
                      priceRange = range;
                    });
                  },
                  onPropTypeChanged: (index) => setState(() {
                    if (propertyTypeIndexes.contains(index)) {
                      propertyTypeIndexes.remove(index);
                    } else {
                      propertyTypeIndexes.add(index);
                    }
                  }),
                  onBathroomsChanged: (index) => setState(() {
                    numOfBathrooms = index;
                  }),
                  onBedroomsChanged: (index) => setState(() {
                    numOfBedrooms = index;
                  }),
                  onStatusChanged: (index) => setState(() {
                    statusIndex = index;
                  }),
                  onFurnishingStatusChanged: (index) => setState(() {
                    furnishingStatusIndex = index;
                  }),
                  onAreaRange: (range) {
                    setState(() {
                      areaRange = range;
                    });
                  },
                  propertyConditionChanged: (index) => setState(() {
                    propertyConditionIndex = index;
                  }),
                ),
              if (widget.objectType == ObjectType.salon)
                FiltWidgetSalonsBody(
                  onPickedCity: (index) {
                    setState(() {
                      cityIndex = index;
                    });
                  },
                  cityIndex: cityIndex,
                  subCategoriesIndex: subCategoriesIndex,
                  hideSubCategories: widget.hideSubcategoriesSalon,
                  onSubCategoryChanged: (index) {
                    subCategoriesIndex ??= [];
                    setState(() {
                      if (subCategoriesIndex?.contains(index) ?? false) {
                        subCategoriesIndex?.remove(index);
                      } else {
                        subCategoriesIndex?.add(index);
                      }
                    });
                  },
                  subCategoryTexts:
                      widget.subCategories.map((e) => e.name ?? '').toList(),
                ),
              if (widget.objectType == ObjectType.healthcare)
                FiltWidgetHealthcareBody(
                  healthcareSubCategory: healthcareSubCategoryIndex,
                  onPickedCity: (index) {
                    setState(() {
                      cityIndex = index;
                    });
                  },
                  subCategoryTexts: widget.healthSubCategories
                      .map((e) => e.name ?? '')
                      .toList(),
                  cityIndex: cityIndex,
                  healthcareType: healthcareType,
                  onHealthSubCategoryIndexChanged: (int index) {
                    setState(() {
                      healthcareSubCategoryIndex = index;
                    });
                  },
                  onHealthCategoryIndexChanged: (int index) {
                    setState(() {
                      healthcareType = healthcareTypes[index]['type'];

                      // update distanceRange upper bound from controller if available
                      final filtersState = context.read<FiltersBloc>().state;
                      healthcareType == HealthcareType.doctor
                          ? context.read<FiltersBloc>().add(GetMaxDistanceEvent(
                              getMaxDistanceParameters:
                                  GetMaxDistanceParameters(type: "doctor")))
                          : healthcareType == HealthcareType.clinic
                              ? context.read<FiltersBloc>().add(
                                  GetMaxDistanceEvent(
                                      getMaxDistanceParameters:
                                          GetMaxDistanceParameters(
                                              type: "clinic")))
                              : healthcareType == HealthcareType.pharmacy
                                  ? context.read<FiltersBloc>().add(
                                      GetMaxDistanceEvent(
                                          getMaxDistanceParameters:
                                              GetMaxDistanceParameters(
                                                  type: "pharmacy")))
                                  :healthcareType == HealthcareType.nurse
                          ?  context.read<FiltersBloc>().add(
                                      GetMaxDistanceEvent(
                                          getMaxDistanceParameters:
                                              GetMaxDistanceParameters(
                                                  type: "nurse"))):null;
                    });
                  },
                  maxDistanceForDoctor: doctorMaxDistance,
                  maxDistanceForClinic: clinicMaxDistance,
                  maxDistanceForNurse: nurseMaxDistance,
                  maxDistanceForPharmacy: pharmacyMaxDistance,
                  onDistanceChange: (max) {
                    setState(() {
                      healthcareType == HealthcareType.doctor
                          ? doctorMaxDistance = max
                          : healthcareType == HealthcareType.nurse
                              ? nurseMaxDistance = max
                              : healthcareType == HealthcareType.pharmacy
                                  ? pharmacyMaxDistance = max
                                  : clinicMaxDistance = max;
                    });
                  },
                ),
              GWidgetDivider(),
              Padding(
                padding: EdgeInsets.only(bottom: 25, top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GWidgetButton(
                      backgroundColor: AppColors.primary,
                      text: S.of(context).Apply,
                      padding: 0,
                      width: 90,
                      raduis: 40,
                      colorText: Colors.white,
                      onPressed: () {
                        GetPropParamters paramters = GetPropParamters(
                          paramsModel: ParamsModel(
                              isEnd: false, page: 1, rowCount: null),
                          cityID: cityIndex == null
                              ? null
                              : App.cities[cityIndex!].id?.toString(),
                          offeringType: offeringTypeIndex == null
                              ? null
                              : widget.filtersModel
                                  .offeringType?[offeringTypeIndex!].value
                                  ?.toString(),
                          minPrice: priceRange.start.toString(),
                          maxPrice: priceRange.end.toString(),
                          minArea: areaRange.start.toString(),
                          maxArea: areaRange.end.toString(),
                          propertyTypes: propertyTypeIndexes
                              .map(
                                (e) =>
                                    widget
                                        .filtersModel.propertyType![e].value ??
                                    '',
                              )
                              .toList(),
                          bathrooms: numOfBathrooms == null
                              ? null
                              : numOfBathrooms == 4
                                  ? '+4'
                                  : (numOfBathrooms! + 1).toString(),
                          bedRooms: numOfBedrooms == null
                              ? null
                              : numOfBedrooms == 4
                                  ? '+4'
                                  : (numOfBedrooms! + 1).toString(),
                          status: statusIndex == null
                              ? null
                              : widget.filtersModel.status?[statusIndex!].value
                                  ?.toString(),
                          furnishingStatus: furnishingStatusIndex == null
                              ? null
                              : widget
                                  .filtersModel
                                  .furnishingStatus?[furnishingStatusIndex!]
                                  .value
                                  ?.toString(),
                          condition: propertyConditionIndex == null
                              ? null
                              : widget
                                  .filtersModel
                                  .propertyCondition?[propertyConditionIndex!]
                                  .value
                                  ?.toString(),
                        );
                        context.read<FiltersBloc>().add(
                            SaveFiltersPickedParametersEvent(
                                filtersPickedParameters:
                                    FiltersPickedParameters(
                                        areaRange: (
                                          areaRange.start,
                                          areaRange.end
                                        ),
                                        cityIndex: cityIndex,
                                        furnishingStatusIndex:
                                            furnishingStatusIndex,
                                        statusIndex: statusIndex,
                                        numOfBathrooms: numOfBathrooms,
                                        numOfBedrooms: numOfBedrooms,
                                        offeringTypeIndex: offeringTypeIndex,
                                        healthcareType: healthcareType,
                                        healthcareSubCategoryIndex:
                                            healthcareSubCategoryIndex,
                                        clinicMaxDistance: clinicMaxDistance,
                                        pharmacyMaxDistance:
                                            pharmacyMaxDistance,
                                        doctorMaxDistance: doctorMaxDistance,
                                        nurseMaxDistance: nurseMaxDistance,
                                        priceRange: (
                                          priceRange.start,
                                          priceRange.end
                                        ),
                                        propertyConditionIndex:
                                            propertyConditionIndex,
                                        propertyTypeIndexes:
                                            propertyTypeIndexes,
                                        subCategoyIndex: subCategoryIndex,
                                        subCategoriesIndex:
                                            subCategoriesIndex)));
                        if (widget.onSave != null) {
                          if (widget.objectType == ObjectType.healthcare) {
                            print("on function ........");
                            GetHealthcareParameters getHealthcareParameters =
                                GetHealthcareParameters(
                                    paramsModel: ParamsModel(
                                        objectType: ObjectType.healthcare,
                                        isEnd: false,
                                        page: 1,
                                        subCategoryID: subCategoryIndex == null
                                            ? null
                                            : widget
                                                .subCategories[
                                                    subCategoryIndex!]
                                                .id,
                                        cityID: cityIndex == null
                                            ? null
                                            : App.cities[cityIndex!].id),
                                    maxDistance:
                                        """${healthcareType == HealthcareType.pharmacy ? pharmacyMaxDistance : healthcareType == HealthcareType.clinic ? clinicMaxDistance : healthcareType == HealthcareType.doctor ? doctorMaxDistance : healthcareType == HealthcareType.nurse ? nurseMaxDistance : 0}""",
                                    subCategoryId:
                                        healthcareSubCategoryIndex != null
                                            ? widget
                                                .healthSubCategories[
                                                    healthcareSubCategoryIndex!]
                                                .id
                                                .toString()
                                            : null,
                                    healthcareType: healthcareType);
                            GetClinicsParameters getClinicsParameters =
                                GetClinicsParameters(
                                    isFilterType:
                                        healthcareType == HealthcareType.clinic
                                            ? true
                                            : null,
                                    paramsModel: ParamsModel(
                                        objectType: ObjectType.healthcare,
                                        isEnd: false,
                                        page: 1,
                                        subCategoryID: subCategoryIndex == null
                                            ? null
                                            : widget
                                                .subCategories[
                                                    subCategoryIndex!]
                                                .id,
                                        maxDistance: clinicMaxDistance,
                                        cityID: cityIndex == null
                                            ? null
                                            : App.cities[cityIndex!].id),
                                    healthcareType: healthcareType);
                            GetHospitalsParameters getHospitalsParameters =
                                GetHospitalsParameters(
                                    isFilterType: healthcareType ==
                                            HealthcareType.hospital
                                        ? true
                                        : null,
                                    paramsModel: ParamsModel(
                                        objectType: ObjectType.healthcare,
                                        isEnd: false,
                                        page: 1,
                                        subCategoryID: subCategoryIndex == null
                                            ? null
                                            : widget
                                                .subCategories[
                                                    subCategoryIndex!]
                                                .id,
                                        cityID: cityIndex == null
                                            ? null
                                            : App.cities[cityIndex!].id),
                                    healthcareType: healthcareType);
                            GetLaboratoryParameters getLaboratoryParameters =
                            GetLaboratoryParameters(
                                    isFilterType: healthcareType ==
                                            HealthcareType.laboratory
                                        ? true
                                        : null,
                                    paramsModel: ParamsModel(
                                        objectType: ObjectType.healthcare,
                                        isEnd: false,
                                        page: 1,
                                        subCategoryID: subCategoryIndex == null
                                            ? null
                                            : widget
                                                .subCategories[
                                                    subCategoryIndex!]
                                                .id,
                                        cityID: cityIndex == null
                                            ? null
                                            : App.cities[cityIndex!].id),
                                    healthcareType: healthcareType);

                            GetRadiologyParameters getRadiologyParameters =
                            GetRadiologyParameters(
                                    isFilterType: healthcareType ==
                                            HealthcareType.radiology
                                        ? true
                                        : null,
                                    paramsModel: ParamsModel(
                                        objectType: ObjectType.healthcare,
                                        isEnd: false,
                                        page: 1,
                                        subCategoryID: subCategoryIndex == null
                                            ? null
                                            : widget
                                                .subCategories[
                                                    subCategoryIndex!]
                                                .id,
                                        cityID: cityIndex == null
                                            ? null
                                            : App.cities[cityIndex!].id),
                                    healthcareType: healthcareType);
                            GetPharmaciesParameters getPharmaciesParameters =
                                GetPharmaciesParameters(
                                    isFilterType: healthcareType ==
                                            HealthcareType.pharmacy
                                        ? true
                                        : null,
                                    paramsModel: ParamsModel(
                                      objectType: ObjectType.healthcare,
                                      isEnd: false,
                                      page: 1,
                                      subCategoryID: subCategoryIndex == null
                                          ? null
                                          : widget
                                              .subCategories[subCategoryIndex!]
                                              .id,
                                      cityID: cityIndex == null
                                          ? null
                                          : App.cities[cityIndex!].id,
                                      maxDistance: pharmacyMaxDistance,
                                    ),
                                    healthcareType: healthcareType);
                            GetDoctorsParameters getDoctorsParameters =
                                GetDoctorsParameters(
                                    isFilterType:
                                        healthcareType == HealthcareType.doctor
                                            ? true
                                            : null,
                                    paramsModel: ParamsModel(
                                        objectType: ObjectType.healthcare,
                                        maxDistance: doctorMaxDistance,
                                        isEnd: false,
                                        page: 1,
                                        subCategoryID: subCategoryIndex == null
                                            ? null
                                            : widget
                                                .subCategories[
                                                    subCategoryIndex!]
                                                .id,
                                        cityID: cityIndex == null
                                            ? null
                                            : App.cities[cityIndex!].id),
                                    healthcareType: healthcareType);
                            GetNursesParameters getNursesParameters =
                                GetNursesParameters(
                                    isFilterType:
                                        healthcareType == HealthcareType.nurse
                                            ? true
                                            : null,
                                    paramsModel: ParamsModel(
                                        objectType: ObjectType.healthcare,
                                        isEnd: false,
                                        maxDistance: nurseMaxDistance,
                                        page: 1,
                                        subCategoryID: subCategoryIndex == null
                                            ? null
                                            : widget
                                                .subCategories[
                                                    subCategoryIndex!]
                                                .id,
                                        cityID: cityIndex == null
                                            ? null
                                            : App.cities[cityIndex!].id),
                                    healthcareType: healthcareType);

                            widget.onSave!(getHealthcareParameters
                                        .healthcareType ==
                                    HealthcareType.doctor
                                ? getDoctorsParameters
                                : getHealthcareParameters.healthcareType ==
                                        HealthcareType.nurse
                                    ? getNursesParameters
                                    : getHealthcareParameters.healthcareType ==
                                            HealthcareType.hospital
                                        ? getHospitalsParameters
                                        :getHealthcareParameters.healthcareType ==
                                            HealthcareType.laboratory
                                        ? getLaboratoryParameters
                                        :getHealthcareParameters.healthcareType ==
                                            HealthcareType.radiology
                                        ? getRadiologyParameters
                                        : getHealthcareParameters
                                                    .healthcareType ==
                                                HealthcareType.pharmacy
                                            ? getPharmaciesParameters
                                            : getHealthcareParameters
                                                        .healthcareType ==
                                                    HealthcareType.clinic
                                                ? getClinicsParameters
                                                : getHealthcareParameters);
                          } else if (widget.objectType == ObjectType.salon) {
                            GetSalonsParameters getSalonsParameters =
                                GetSalonsParameters(
                              paramsModel: ParamsModel(
                                  objectType: ObjectType.salon,
                                  isEnd: false,
                                  page: 1,
                                  subCategoriesIDs: subCategoriesIndex,
                                  cityID: cityIndex == null
                                      ? null
                                      : App.cities[cityIndex!].id),
                            );
                            widget.onSave!(getSalonsParameters);
                          } else {
                            widget.onSave!(paramters);
                          }
                        } else {
                          if (widget.onSaveAdd != null) {
                            widget.onSaveAdd!();
                          }
                          context
                              .read<HomeBloc>()
                              .add(GetPropEvent(getPropParamters: paramters));
                        }
                        Navigator.pop(context);
                      },
                    ),
                    SizedBox(width: 15),
                    GWidgetButton(
                      backgroundColor: Colors.transparent,
                      border: Border.all(color: AppColors.primary),
                      text: S.of(context).ResetFilter,
                      padding: 0,
                      width: 150,
                      raduis: 40,
                      colorText: AppColors.primary,
                      onPressed: () {
                        context.read<FiltersBloc>().add(
                            SaveFiltersPickedParametersEvent(
                                filtersPickedParameters:
                                    FiltersPickedParameters()));
                        setState(() {
                          cityIndex = null;
                          offeringTypeIndex = null;
                          propertyTypeIndexes = [];
                          numOfBathrooms = null;
                          numOfBedrooms = null;
                          furnishingStatusIndex = null;
                          statusIndex = null;
                          propertyConditionIndex = null;
                          priceRange = App.propertiesPriceRange;
                          areaRange = RangeValues(0, 1000);
                          subCategoryIndex = null;
                          subCategoriesIndex = null;
                          if (widget.objectType == ObjectType.healthcare) {
                            final filtersState =
                                context.read<FiltersBloc>().state;
                            pharmacyMaxDistance =
                                filtersState.maxDistanceForPharmacy;
                            clinicMaxDistance =
                                filtersState.maxDistanceForClinic;
                            doctorMaxDistance =
                                filtersState.maxDistanceForDoctor;
                            nurseMaxDistance = filtersState.maxDistanceForNurse;
                          }
                          healthcareType = null;
                          healthcareSubCategoryIndex = null;
                        });
                        if (widget.onReset != null) {
                          /* context.read<HealthcareBloc>().add(GetHealthcareItemsEvent(
                              getHealthcareParameters: GetHealthcareParameters()));*/
                          context.read<HealthcareBloc>().add(GetPharmaciesEvent(
                              getPharmaciesParameters: GetPharmaciesParameters(
                                  paramsModel:
                                      ParamsModel(isEnd: false, page: 1))));
                          context.read<HealthcareBloc>().add(GetClinicsEvent(
                              getClinicsParameters: GetClinicsParameters(
                                  paramsModel:
                                      ParamsModel(isEnd: false, page: 1))));
                          context.read<HealthcareBloc>().add(GetDoctorsEvent(
                              getDoctorsParameters: GetDoctorsParameters(
                                  paramsModel:
                                      ParamsModel(isEnd: false, page: 1))));
                          context.read<HealthcareBloc>().add(GetNursesEvent(
                              getNursesParameters: GetNursesParameters(
                                  paramsModel:
                                      ParamsModel(isEnd: false, page: 1))));
                          context.read<HealthcareBloc>().add(GetHospitalsEvent(
                              getHospitalsParameters: GetHospitalsParameters(
                                  paramsModel:
                                      ParamsModel(isEnd: false, page: 1))));
                          context.read<HealthcareBloc>().add(GetLaboratoriesEvent(
                              getLaboratoryParameters: GetLaboratoryParameters(
                                  paramsModel:
                                      ParamsModel(isEnd: false, page: 1))));
                          context.read<HealthcareBloc>().add(GetRadiologiesEvent(
                              getRadiologyParameters: GetRadiologyParameters(
                                  paramsModel:
                                      ParamsModel(isEnd: false, page: 1))));

                          widget.onReset!();
                        } else {
                          print("else");
                          context.read<HomeBloc>().add(GetPropEvent(
                              getPropParamters: GetPropParamters(
                                  paramsModel: ParamsModel(
                                      isEnd: false, page: 1, rowCount: null))));
                        }
                      },
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class FiltersPickedParameters extends Equatable {
  final int? cityIndex;
  final int? offeringTypeIndex;
  final List<int> propertyTypeIndexes;
  final int? numOfBathrooms;
  final int? numOfBedrooms;
  final int? furnishingStatusIndex;
  final int? statusIndex;
  final int? propertyConditionIndex;

  final (double, double)? priceRange;
  final int? pharmacyMaxDistance;
  final int? clinicMaxDistance;
  final int? doctorMaxDistance;
  final int? nurseMaxDistance;
  final (double, double) areaRange;
  final int? subCategoyIndex;
  final List<int>? subCategoriesIndex;
  final int? healthcareSubCategoryIndex;
  final HealthcareType? healthcareType;

  const FiltersPickedParameters(
      {this.cityIndex,
      this.offeringTypeIndex,
      this.propertyTypeIndexes = const [],
      this.numOfBathrooms,
      this.numOfBedrooms,
      this.priceRange,
      this.areaRange = const (0, 1000),
      this.clinicMaxDistance,
      this.doctorMaxDistance,
      this.nurseMaxDistance,
      this.pharmacyMaxDistance,
      this.furnishingStatusIndex,
      this.statusIndex,
      this.propertyConditionIndex,
      this.subCategoyIndex,
      this.subCategoriesIndex,
      this.healthcareType,
      this.healthcareSubCategoryIndex});

  @override
  List<Object?> get props => [
        cityIndex,
        offeringTypeIndex,
        propertyTypeIndexes,
        numOfBathrooms,
        numOfBedrooms,
        priceRange,
        areaRange,
        furnishingStatusIndex,
        statusIndex,
        propertyConditionIndex,
        subCategoyIndex,
        subCategoriesIndex,
        healthcareType,
        healthcareSubCategoryIndex,
        doctorMaxDistance,
        nurseMaxDistance,
        pharmacyMaxDistance,
        clinicMaxDistance
      ];
}
