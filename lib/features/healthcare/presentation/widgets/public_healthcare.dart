import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/params/params_model.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_clinics_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors_and_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_healthcare.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_pharmacies_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_uc.dart';
import 'package:super_app/features/healthcare/presentation/screens/laboratory_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/pharmacy_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/radiology_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/widgets/pharmacies_widgets/pharmacy_details.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';
import 'package:super_app/features/start/presentation/widgets/doctor_start_widget_card.dart';
import 'package:super_app/features/start/presentation/widgets/healthcare_typed_start_details.dart';
import '../../../../app.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../configs/app_locale.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../domain/usecases/get_doctors.dart';
import '../../domain/usecases/get_laboratory_uc.dart';
import '../controller/healthcare_bloc.dart';
import '../screens/doctor_info_scr.dart';
import '../screens/phramacy_scr.dart';
import '../widgets/clinics_widgets/clinics_cards.dart';
import '../widgets/hospital_cards.dart';
import '../widgets/pharmacies_widgets/pharmacies_cards.dart';

class PublicHealthcare extends StatelessWidget {
  const PublicHealthcare({super.key});

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    final localeController =
        LocaleControllerProvider.of(App.scaffoldMessengerKey.currentContext!);
    final langCode = localeController.locale.languageCode;

    List images = [
      langCode == 'ar' ? ImgAsset.pharmaciesAr : ImgAsset.pharmacies,
      langCode == 'ar' ? ImgAsset.clinicsAr : ImgAsset.clinics,
      langCode == 'ar' ? ImgAsset.doctorsAr : ImgAsset.doctors,
      langCode == 'ar' ? ImgAsset.nursesAr : ImgAsset.nurses,
      langCode == 'ar' ? ImgAsset.hospitalsAr : ImgAsset.hospitals,
      langCode == 'ar' ? ImgAsset.laboratoryAr : ImgAsset.laboratory,
      langCode == 'ar' ? ImgAsset.radiologyAr : ImgAsset.radiology,
    ];
    return BlocBuilder<HealthcareBloc, HealthcareState>(
        builder: (context, state) {
      bool allLoading = state.healthcareState == RequestState.loading ||
          state.pharmaciesState == RequestState.loading ||
          state.clinicsState == RequestState.loading ||
          state.hospitalsState == RequestState.loading ||
          state.doctorState == RequestState.loading ||
          state.nurseState == RequestState.loading;

      return ListView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        children: [
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                child: Text(
                  S.of(context).SelectCategory,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: isLight ? Colors.black : Colors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 480,
            child: GridView.builder(
              itemCount: 7,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.6,
                  crossAxisSpacing: 10),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () async {
                    if (allLoading) {
                    } else {
                      index == 5
                          ? context.read<HealthcareBloc>().add(
                                  GetLaboratoriesEvent(
                                      getLaboratoryParameters:
                                          GetLaboratoryParameters(
                                isFilterType: true,
                                paramsModel: ParamsModel(
                                  isEnd: false,
                                  page: 1,
                                ),
                              )))
                          : index == 6
                              ? context.read<HealthcareBloc>().add(
                                      GetRadiologiesEvent(
                                          getRadiologyParameters:
                                              GetRadiologyParameters(
                                    isFilterType: true,
                                    paramsModel: ParamsModel(
                                      isEnd: false,
                                      page: 1,
                                    ),
                                  )))
                              : index == 3
                                  ? context.read<HealthcareBloc>().add(
                                          GetNursesEvent(
                                              getNursesParameters:
                                                  GetNursesParameters(
                                        isFilterType: true,
                                        paramsModel: ParamsModel(
                                          isEnd: false,
                                          page: 1,
                                        ),
                                      )))
                                  : index == 2
                                      ? context.read<HealthcareBloc>().add(
                                              GetDoctorsEvent(
                                                  getDoctorsParameters:
                                                      GetDoctorsParameters(
                                            isFilterType: true,
                                            paramsModel: ParamsModel(
                                              isEnd: false,
                                              page: 1,
                                            ),
                                          )))
                                      : index == 4
                                          ? context
                                              .read<HealthcareBloc>()
                                              .add(GetHospitalsEvent(
                                                  getHospitalsParameters:
                                                      GetHospitalsParameters(
                                                isFilterType: true,
                                                paramsModel: ParamsModel(
                                                  isEnd: false,
                                                  page: 1,
                                                ),
                                              )))
                                          : index == 0
                                              ? context
                                                  .read<HealthcareBloc>()
                                                  .add(GetPharmaciesEvent(
                                                      getPharmaciesParameters:
                                                          GetPharmaciesParameters(
                                                    isFilterType: true,
                                                    paramsModel: ParamsModel(
                                                      isEnd: false,
                                                      page: 1,
                                                    ),
                                                  )))
                                              : index == 1
                                                  ? context
                                                      .read<HealthcareBloc>()
                                                      .add(GetClinicsEvent(
                                                          getClinicsParameters:
                                                              GetClinicsParameters(
                                                        isFilterType: true,
                                                        paramsModel:
                                                            ParamsModel(
                                                          isEnd: false,
                                                          page: 1,
                                                        ),
                                                      )))
                                                  : null;
                    }
                  },
                  child: Stack(
                    children: [
                      state.healthcareState == RequestState.loading ||
                              state.pharmaciesState == RequestState.loading ||
                              state.clinicsState == RequestState.loading ||
                              state.hospitalsState == RequestState.loading ||
                              state.doctorState == RequestState.loading ||
                              state.nurseState == RequestState.loading ||
                              state.laboratoriesState == RequestState.loading ||
                              state.radiologiesState == RequestState.loading
                          ? ShimmerBox(
                              height: double.infinity,
                              width: double.infinity,
                              borderRadius: BorderRadius.circular(5),
                            )
                          : Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  image: state.healthcareState ==
                                              RequestState.loading ||
                                          state.pharmaciesState ==
                                              RequestState.loading ||
                                          state.clinicsState ==
                                              RequestState.loading ||
                                          state.hospitalsState ==
                                              RequestState.loading ||
                                          state.doctorState ==
                                              RequestState.loading ||
                                          state.nurseState ==
                                              RequestState.loading
                                      ? null
                                      : DecorationImage(
                                          fit: BoxFit.fill,
                                          image: AssetImage(images[index])),
                                  borderRadius: BorderRadius.circular(5)),
                            ),
                    ],
                  ),
                );
              },
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Text(S.of(context).Hospitals,
              style: AppFontStyle(fontWeight: FontWeight.w500, fontSize: 16)
                  .getFontStyle()),
          SizedBox(
            height: 20,
          ),
          state.hospitalsState == RequestState.loading
              ? SizedBox(
                  height: 325,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  ))
              : HospitalsCards(hospitals: state.hospitalsList),
          allLoading
              ? Container()
              : SeeAllWidget(
                  text: S.of(context).seeAllHospitals,
                  function: () {
                    context.read<HealthcareBloc>().add(GetHospitalsEvent(
                            getHospitalsParameters: GetHospitalsParameters(
                          isFilterType: true,
                          paramsModel: ParamsModel(
                            isEnd: false,
                            page: 1,
                          ),
                        )));
                  }),
          SizedBox(
            height: 20,
          ),
          Text(S.of(context).Pharmacies,
              style: AppFontStyle(fontWeight: FontWeight.w500, fontSize: 16)
                  .getFontStyle()),
          SizedBox(
            height: 20,
          ),
          state.pharmaciesState == RequestState.loading
              ? SizedBox(
                  height: 325,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  ))
              : PharmaciesCards(pharmacies: state.pharmacyList),
          allLoading
              ? Container()
              : SeeAllWidget(
                  text: S.of(context).seeAllPharmacies,
                  function: () {
                    context.read<HealthcareBloc>().add(GetPharmaciesEvent(
                            getPharmaciesParameters: GetPharmaciesParameters(
                          isFilterType: true,
                          paramsModel: ParamsModel(
                            isEnd: false,
                            page: 1,
                          ),
                        )));
                  }),
          SizedBox(
            height: 20,
          ),
          Text(S.of(context).Clinics,
              style: AppFontStyle(fontWeight: FontWeight.w500, fontSize: 16)
                  .getFontStyle()),
          SizedBox(
            height: 20,
          ),
          state.clinicsState == RequestState.loading
              ? SizedBox(
                  height: 325,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  ))
              : ClinicsCards(
                  clinics: state.clinicList,
                ),
          allLoading
              ? Container()
              : SeeAllWidget(
                  text: S.of(context).seeAllClinics,
                  function: () {
                    context.read<HealthcareBloc>().add(GetClinicsEvent(
                            getClinicsParameters: GetClinicsParameters(
                          isFilterType: true,
                          paramsModel: ParamsModel(
                            isEnd: false,
                            page: 1,
                          ),
                        )));
                  }),
          SizedBox(
            height: 20,
          ),
          Text(S.of(context).Doctors,
              style: AppFontStyle(fontWeight: FontWeight.w500, fontSize: 16)
                  .getFontStyle()),
          SizedBox(
            height: 20,
          ),
          SizedBox(
            height: 325,
            child: state.doctorState == RequestState.loading
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  )
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.doctorList.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) =>
                                DoctorInfoScr(doctor: state.doctorList[index]),
                          ));
                        },
                        child: DoctorStartDetails(
                          doctor: state.doctorList[index],
                          onBook: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => DoctorInfoScr(
                                  doctor: state.doctorList[index]),
                            ));
                          },
                        ),
                      );
                    },
                  ),
          ),
          allLoading
              ? Container()
              : SeeAllWidget(
                  text: S.of(context).seeAllDoctors,
                  function: () {
                    context.read<HealthcareBloc>().add(GetDoctorsEvent(
                            getDoctorsParameters: GetDoctorsParameters(
                          isFilterType: true,
                          paramsModel: ParamsModel(
                            isEnd: false,
                            page: 1,
                          ),
                        )));
                  }),
          SizedBox(
            height: 20,
          ),
          Text(S.of(context).Nurses,
              style: AppFontStyle(fontWeight: FontWeight.w500, fontSize: 16)
                  .getFontStyle()),
          SizedBox(
            height: 20,
          ),
          SizedBox(
            height: 325,
            child: state.nurseState == RequestState.loading
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  )
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.nursesList.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) =>
                                DoctorInfoScr(doctor: state.nursesList[index]),
                          ));
                        },
                        child: DoctorStartDetails(
                          doctor: state.nursesList[index],
                          onBook: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => DoctorInfoScr(
                                  doctor: state.doctorList[index]),
                            ));
                          },
                        ),
                      );
                    },
                  ),
          ),
          allLoading
              ? Container()
              : SeeAllWidget(
                  text: S.of(context).seeAllNurses,
                  function: () {
                    context.read<HealthcareBloc>().add(GetNursesEvent(
                            getNursesParameters: GetNursesParameters(
                          isFilterType: true,
                          paramsModel: ParamsModel(
                            isEnd: false,
                            page: 1,
                          ),
                        )));
                  }),
          SizedBox(
            height: 20,
          ),
          Text(S.of(context).Laboratories,
              style: AppFontStyle(fontWeight: FontWeight.w500, fontSize: 16)
                  .getFontStyle()),
          SizedBox(
            height: 20,
          ),
          SizedBox(
            height: 325,
            child: state.laboratoriesState == RequestState.loading
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  )
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.laboratoriesList.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) {
                                return LaboratoryInfoScr(
                                    laboratoryId:
                                        state.laboratoriesList[index].id);
                              },
                            ));
                          },
                          child: HealthcareTypedStartDetails(
                            laboratory: state.laboratoriesList[index],
                          ));
                    },
                  ),
          ),
          allLoading
              ? Container()
              : SeeAllWidget(
                  text: S.of(context).seeAllLaboratories,
                  function: () {
                    context.read<HealthcareBloc>().add(GetLaboratoriesEvent(
                            getLaboratoryParameters: GetLaboratoryParameters(
                          isFilterType: true,
                          paramsModel: ParamsModel(
                            isEnd: false,
                            page: 1,
                          ),
                        )));
                  }),
          SizedBox(
            height: 20,
          ),
          Text(S.of(context).Radiologies,
              style: AppFontStyle(fontWeight: FontWeight.w500, fontSize: 16)
                  .getFontStyle()),
          SizedBox(
            height: 20,
          ),
          SizedBox(
              height: 325,
              child: state.nurseState == RequestState.loading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    )
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.radiologiesList.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) {
                                  return RadiologyInfoScr(
                                      radiologyId:
                                          state.radiologiesList[index].id);
                                },
                              ));
                            },
                            child: HealthcareTypedStartDetails(
                              radiology: state.radiologiesList[index],
                            ));
                      })),
          allLoading
              ? Container()
              : SeeAllWidget(
                  text: S.of(context).seeAllRadiologies,
                  function: () {
                    context.read<HealthcareBloc>().add(GetRadiologiesEvent(
                            getRadiologyParameters: GetRadiologyParameters(
                          isFilterType: true,
                          paramsModel: ParamsModel(
                            isEnd: false,
                            page: 1,
                          ),
                        )));
                  }),
          SizedBox(
            height: 20,
          ),
        ],
      );
    });
  }
}

class SeeAllWidget extends StatelessWidget {
  const SeeAllWidget({super.key, required this.text, required this.function});

  final String text;
  final Function function;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        GestureDetector(
          onTap: () async {
            function();
          },
          child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.black.withOpacity(0.1),
                border: Border.all(color: Colors.white.withOpacity(0.2))),
            height: 60,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(text,
                      style: AppFontStyle(
                              fontSize: 14,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w400)
                          .getFontStyle()),
                  SizedBox(
                    width: 10,
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 20,
                    color: AppColors.primary,
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
