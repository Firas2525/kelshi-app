import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/params/params_model.dart';
import 'package:shimmer/shimmer.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_clinics_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_pharmacies_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_uc.dart';
import 'package:super_app/features/healthcare/presentation/screens/laboratory_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/pharmacy_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/radiology_info_scr.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';
import 'package:super_app/features/start/presentation/widgets/doctor_start_widget_card.dart';
import 'package:super_app/features/start/presentation/widgets/healthcare_typed_start_details.dart';
import '../../../../app.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../configs/app_locale.dart';
import '../../../../core/general_widgets/g_widget_infinit_list.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../cart/presentation/controller/cart_bloc.dart';
import '../../../start/presentation/widgets/healthcare_start_details.dart';
import '../../domain/usecases/get_doctors.dart';
import '../controller/healthcare_bloc.dart';
import '../widgets/clinics_widgets/clinics_cards.dart';
import '../widgets/hospital_cards.dart';
import '../widgets/pharmacies_widgets/pharmacies_cards.dart';
import '../widgets/public_healthcare.dart';
import 'clinic_info_scr.dart';
import 'doctor_info_scr.dart';
import 'hospital_info_scr.dart';

Color borderPharColor = Color(0xff979797);

class PharmacyScr extends StatefulWidget {
  const PharmacyScr({super.key, required this.isList, this.healthcareType});

  final bool isList;
  final HealthcareType? healthcareType;

  @override
  State<PharmacyScr> createState() => _PharmacyScrState();
}

class _PharmacyScrState extends State<PharmacyScr> {
  @override
  void initState() {
    if (context.read<HealthcareBloc>().state.pharmacyList.isEmpty ||
        context.read<HealthcareBloc>().state.doctorList.isEmpty ||
        context.read<HealthcareBloc>().state.clinicList.isEmpty ||
        context.read<HealthcareBloc>().state.nursesList.isEmpty ||
        context.read<HealthcareBloc>().state.hospitalsList.isEmpty ||
        context.read<HealthcareBloc>().state.radiologiesList.isEmpty ||
        context.read<HealthcareBloc>().state.laboratoriesList.isEmpty ||
        context.read<HealthcareBloc>().state.healthcareState == RequestState.error) {
      context.read<HealthcareBloc>().add(GetPharmaciesEvent(
          getPharmaciesParameters: GetPharmaciesParameters(
              paramsModel: ParamsModel(isEnd: false, page: 1))));
      context.read<HealthcareBloc>().add(GetClinicsEvent(
          getClinicsParameters: GetClinicsParameters(
              paramsModel: ParamsModel(isEnd: false, page: 1))));
      context.read<HealthcareBloc>().add(GetDoctorsEvent(
          getDoctorsParameters: GetDoctorsParameters(
              paramsModel: ParamsModel(isEnd: false, page: 1))));
      context.read<HealthcareBloc>().add(GetNursesEvent(
          getNursesParameters: GetNursesParameters(
              paramsModel: ParamsModel(isEnd: false, page: 1))));
      context.read<HealthcareBloc>().add(GetHospitalsEvent(
          getHospitalsParameters: GetHospitalsParameters(
              paramsModel: ParamsModel(isEnd: false, page: 1))));
      context.read<HealthcareBloc>().add(GetLaboratoriesEvent(
          getLaboratoryParameters: GetLaboratoryParameters(
              paramsModel: ParamsModel(isEnd: false, page: 1))));
      context.read<HealthcareBloc>().add(GetRadiologiesEvent(
          getRadiologyParameters: GetRadiologyParameters(
              paramsModel: ParamsModel(isEnd: false, page: 1))));
    }

    /* if (App.userModel.token != null) {
      context.read<CartBloc>().add(GetCartItemsEvent());
      context
          .read<ProfileBloc>()
          .add(GetCurrentUserEvent(noParameters: NoParameters()));
    }*/
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;

    return BlocBuilder<HealthcareBloc, HealthcareState>(
        builder: (context, state) {
      if (state.healthcareState == RequestState.loaded &&
          state.healthcareType == null) {
        return state.healthcareType == null ? PublicHealthcare() : Container();
      } else if (state.healthcareType == HealthcareType.pharmacy &&
          state.healthcareState == RequestState.loaded) {
        return state.pharmaciesState == RequestState.loading &&
                state.pharmacyList.isEmpty
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              )
            : state.pharmacyList.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        ImgAsset.IllustrationImage,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        S.of(context).noItems,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                            color: isLight ? Colors.black : Colors.white),
                      ),
                    ],
                  )
                : GWidgetInfinteList(
                    isEnd: context
                        .read<HealthcareBloc>()
                        .state
                        .getPharmaciesParameters
                        .paramsModel
                        .isEnd,
                    isScroll: true,
                    isLoading:
                        context.read<HealthcareBloc>().state.pharmaciesState ==
                            RequestState.loading,
                    onEnd: () {
                      context.read<HealthcareBloc>().add(GetPharmaciesEvent(
                              getPharmaciesParameters:
                                  state.getPharmaciesParameters.copyWith(
                            isFilterType: true,
                            paramsModel: context
                                .read<HealthcareBloc>()
                                .state
                                .getPharmaciesParameters
                                .paramsModel,
                            healthcareType: HealthcareType.pharmacy,
                          )));
                    },
                    items: List.generate(
                      state.pharmacyList.length,
                      (index) => Container(
                        margin:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) {
                                return PharmacyInfoScr(
                                    id: state.pharmacyList[index].id);
                              },
                            ));
                          },
                          child: HealthcareStartDetails(
                            pharmacy: state.pharmacyList[index],
                            fromSearch: true,
                          ),
                        ),
                      ),
                    ),
                  );
      } else if (state.healthcareType == HealthcareType.hospital &&
          state.healthcareState == RequestState.loaded) {
        return state.hospitalsState == RequestState.loading &&
                state.hospitalsList.isEmpty
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              )
            : state.hospitalsList.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        ImgAsset.IllustrationImage,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        S.of(context).noItems,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                            color: isLight ? Colors.black : Colors.white),
                      ),
                    ],
                  )
                : GWidgetInfinteList(
                    isEnd: context
                        .read<HealthcareBloc>()
                        .state
                        .getHospitalsParameters
                        .paramsModel
                        .isEnd,
                    isScroll: true,
                    isLoading:
                        context.read<HealthcareBloc>().state.hospitalsState ==
                            RequestState.loading,
                    onEnd: () {
                      context.read<HealthcareBloc>().add(GetHospitalsEvent(
                              getHospitalsParameters:
                                  state.getHospitalsParameters.copyWith(
                            isFilterType: true,
                            paramsModel: context
                                .read<HealthcareBloc>()
                                .state
                                .getHospitalsParameters
                                .paramsModel,
                            healthcareType: HealthcareType.hospital,
                          )));
                    },
                    items: List.generate(
                      state.hospitalsList.length,
                      (index) => Container(
                        margin:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) {
                                return HospitalInfoScr(
                                  hospitalId: state.hospitalsList[index].id,
                                );
                              },
                            ));
                          },
                          child: HospitalStartDetails(
                            hospital: state.hospitalsList[index],
                            fromSearch: true,
                          ),
                        ),
                      ),
                    ),
                  );
      } else if (state.healthcareType == HealthcareType.clinic &&
          state.healthcareState == RequestState.loaded) {
        return state.clinicsState == RequestState.loading &&
                state.clinicList.isEmpty
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              )
            : state.clinicList.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        ImgAsset.IllustrationImage,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        S.of(context).noItems,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                            color: isLight ? Colors.black : Colors.white),
                      ),
                    ],
                  )
                : GWidgetInfinteList(
                    isEnd: context
                        .read<HealthcareBloc>()
                        .state
                        .getClinicsParameters
                        .paramsModel
                        .isEnd,
                    isScroll: true,
                    isLoading:
                        context.read<HealthcareBloc>().state.clinicsState ==
                            RequestState.loading,
                    onEnd: () {
                      context.read<HealthcareBloc>().add(GetClinicsEvent(
                              getClinicsParameters:
                                  state.getClinicsParameters.copyWith(
                            isFilterType: true,
                            paramsModel: context
                                .read<HealthcareBloc>()
                                .state
                                .getClinicsParameters
                                .paramsModel,
                            healthcareType: HealthcareType.clinic,
                          )));
                    },
                    items: List.generate(
                      state.clinicList.length,
                      (index) => Container(
                        margin:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => ClinicInfoScr(
                                        id: int.parse(
                                          state.clinicList[index].id.toString(),
                                        ),
                                        clinic: null,
                                      )));
                            },
                            child: HealthcareStartDetails(
                              clinic: state.clinicList[index],
                              fromSearch: true,
                            )),
                      ),
                    ),
                  );
      } else if (state.healthcareType == HealthcareType.nurse &&
          state.healthcareState == RequestState.loaded) {
        return state.nurseState == RequestState.loading &&
                state.nursesList.isEmpty
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              )
            : state.nursesList.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        ImgAsset.IllustrationImage,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        S.of(context).noItems,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                            color: isLight ? Colors.black : Colors.white),
                      ),
                    ],
                  )
                : GWidgetInfinteList(
                    isEnd: context
                        .read<HealthcareBloc>()
                        .state
                        .getNursesParameters
                        .paramsModel
                        .isEnd,
                    isScroll: true,
                    isLoading:
                        context.read<HealthcareBloc>().state.nurseState ==
                            RequestState.loading,
                    onEnd: () {
                      context.read<HealthcareBloc>().add(GetNursesEvent(
                              getNursesParameters:
                                  state.getNursesParameters.copyWith(
                            isFilterType: true,
                            paramsModel: context
                                .read<HealthcareBloc>()
                                .state
                                .getNursesParameters
                                .paramsModel,
                            healthcareType: HealthcareType.nurse,
                          )));
                    },
                    items: List.generate(
                        state.nursesList.length,
                        (index) => Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => DoctorInfoScr(
                                      doctor: state.nursesList[index]),
                                ));
                              },
                              child: DoctorStartDetails(
                                  fromSearch: true,
                                  doctor: state.nursesList[index],
                                  onBook: () {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) => DoctorInfoScr(
                                          doctor: state.nursesList[index]),
                                    ));
                                  }),
                            ))));
      } else if (state.healthcareType == HealthcareType.doctor &&
          state.healthcareState == RequestState.loaded) {
        return state.doctorState == RequestState.loading &&
                state.doctorList.isEmpty
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              )
            : state.doctorList.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        ImgAsset.IllustrationImage,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        S.of(context).noItems,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                            color: isLight ? Colors.black : Colors.white),
                      ),
                    ],
                  )
                : GWidgetInfinteList(
                    isEnd: context
                        .read<HealthcareBloc>()
                        .state
                        .getDoctorsParameters
                        .paramsModel
                        .isEnd,
                    isScroll: true,
                    isLoading:
                        context.read<HealthcareBloc>().state.doctorState ==
                            RequestState.loading,
                    onEnd: () {
                      context.read<HealthcareBloc>().add(GetDoctorsEvent(
                              getDoctorsParameters:
                                  state.getDoctorsParameters.copyWith(
                            isFilterType: true,
                            paramsModel: context
                                .read<HealthcareBloc>()
                                .state
                                .getDoctorsParameters
                                .paramsModel,
                            healthcareType: HealthcareType.doctor,
                          )));
                    },
                    items: List.generate(
                        state.doctorList.length,
                        (index) => Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => DoctorInfoScr(
                                        doctor: state.doctorList[index]),
                                  ));
                                },
                                child: DoctorStartDetails(
                                    fromSearch: true,
                                    doctor: state.doctorList[index],
                                    onBook: () {
                                      Navigator.of(context)
                                          .push(MaterialPageRoute(
                                        builder: (context) => DoctorInfoScr(
                                            doctor: state.doctorList[index]),
                                      ));
                                    })))));
      } else if (state.healthcareType == HealthcareType.laboratory &&
          state.healthcareState == RequestState.loaded) {
        return state.laboratoriesState == RequestState.loading &&
                state.laboratoriesList.isEmpty
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              )
            : state.laboratoriesList.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        ImgAsset.IllustrationImage,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        S.of(context).noItems,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                            color: isLight ? Colors.black : Colors.white),
                      ),
                    ],
                  )
                : GWidgetInfinteList(
                    isEnd: context
                        .read<HealthcareBloc>()
                        .state
                        .getLaboratoriesParameters
                        .paramsModel
                        .isEnd,
                    isScroll: true,
                    isLoading: context
                            .read<HealthcareBloc>()
                            .state
                            .laboratoriesState ==
                        RequestState.loading,
                    onEnd: () {
                      context.read<HealthcareBloc>().add(GetLaboratoriesEvent(
                              getLaboratoryParameters:
                                  state.getLaboratoriesParameters.copyWith(
                            isFilterType: true,
                            paramsModel: context
                                .read<HealthcareBloc>()
                                .state
                                .getLaboratoriesParameters
                                .paramsModel,
                            healthcareType: HealthcareType.laboratory,
                          )));
                    },
                    items: List.generate(
                        state.laboratoriesList.length,
                        (index) => Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => LaboratoryInfoScr(
                                        laboratoryId:
                                            state.laboratoriesList[index].id),
                                  ));
                                },
                                child: HealthcareTypedStartDetails(
                                  fromSearch: true,
                                  laboratory: state.laboratoriesList[index],
                                )))));
      } else if (state.healthcareType == HealthcareType.radiology &&
          state.healthcareState == RequestState.loaded) {
        return state.radiologiesState == RequestState.loading &&
                state.radiologiesList.isEmpty
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              )
            : state.radiologiesList.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        ImgAsset.IllustrationImage,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        S.of(context).noItems,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                            color: isLight ? Colors.black : Colors.white),
                      ),
                    ],
                  )
                : GWidgetInfinteList(
                    isEnd: context
                        .read<HealthcareBloc>()
                        .state
                        .getRadiologiesParameters
                        .paramsModel
                        .isEnd,
                    isScroll: true,
                    isLoading:
                        context.read<HealthcareBloc>().state.radiologiesState ==
                            RequestState.loading,
                    onEnd: () {
                      context.read<HealthcareBloc>().add(GetRadiologiesEvent(
                              getRadiologyParameters:
                                  state.getRadiologiesParameters.copyWith(
                            isFilterType: true,
                            paramsModel: context
                                .read<HealthcareBloc>()
                                .state
                                .getRadiologiesParameters
                                .paramsModel,
                            healthcareType: HealthcareType.radiology,
                          )));
                    },
                    items: List.generate(
                        state.radiologiesList.length,
                        (index) => Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => RadiologyInfoScr(
                                        radiologyId:
                                            state.radiologiesList[index].id),
                                  ));
                                },
                                child: HealthcareTypedStartDetails(
                                  fromSearch: true,
                                  radiology: state.radiologiesList[index],
                                )))));
      } else if (state.healthcareState == RequestState.loading) {
        print("hereeeeeeeeeee");
        return Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        );
      } else {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              ImgAsset.IllustrationImage,
            ),
            const SizedBox(height: 4),
            Text(
              S.of(context).noItems,
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: isLight ? Colors.black : Colors.white),
            ),
          ],
        );
      }
    });
  }
}

class ShimmerBox extends StatelessWidget {
  final double height;
  final double width;
  final BorderRadius borderRadius;

  const ShimmerBox({
    super.key,
    required this.height,
    required this.width,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: borderRadius,
        ),
      ),
    );
  }
}
