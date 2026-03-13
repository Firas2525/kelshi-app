import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/healthcare/presentation/screens/doctor_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/laboratory_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/radiology_info_scr.dart';
import 'package:super_app/features/home/presentation/controller/home_bloc.dart';
import 'package:super_app/core/general_models/home_service_model/g_model_service.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/save/presentation/widgets/savedHealthcareItemWidget.dart';
import 'package:super_app/features/start/presentation/widgets/doctor_start_widget_card.dart';
import 'package:super_app/features/start/presentation/widgets/healthcare_typed_start_details.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_app_bar_icon.dart';
import '../../../../core/general_widgets/g_widget_services_pick.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../cars/presentation/widgets/cars_widget_list.dart';
import '../../../healthcare/data/models/bussToHealth.dart';
import '../../../healthcare/presentation/screens/clinic_info_scr.dart';
import '../../../healthcare/presentation/screens/pharmacy_info_scr.dart';
import '../../../home_service/presentation/widgets/hs_providers_widgets/hs_provider_widget_card.dart';
import '../../../property/presentation/widgets/property_card/prop_widget_list_view.dart';
import '../../../home/data/models/prop_model/prop_model.dart';
import '../../../salon/presentation/screens/salons_scr.dart';
import '../../../start/presentation/widgets/healthcare_start_details.dart';
import 'save_widget_empty.dart';

texts(BuildContext context) => [
      {
        'text': S.of(context).Properties,
        'icon': ImgAsset.propertiesIcon,
      },
      {
        'text': S.of(context).Salons,
        'icon': ImgAsset.salonsIcon,
      },
      {
        'text': S.of(context).cars,
        'icon': ImgAsset.carIcon,
      },
      {
        'text': S.of(context).healthcare,
        'icon': ImgAsset.pharmaciesIcon,
      },
      {
        'text': S.of(context).home_services,
        'icon': ImgAsset.homeServiceIcon,
      }
    ];

class SaveItemsBody extends StatefulWidget {
  const SaveItemsBody(
      {super.key,
      required this.isLoading,
      required this.propList,
      required this.carList,
      required this.salonsList,
      required this.servicesList});

  final bool isLoading;
  final List<SalonModel> salonsList;
  final List<PropModel> propList;
  final List<CarModel> carList;
  final List<GModelService> servicesList;

  @override
  State<SaveItemsBody> createState() => _SaveItemsBodyState();
}

class _SaveItemsBodyState extends State<SaveItemsBody> {
  int chosenIndex = 0;

  @override
  void initState() {

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
        buildWhen: (previous, current) =>
            previous?.savePropRequestState != current.savePropRequestState,
        builder: (context, state) {

          return GWidgetAppBarIcon(
            imgAsset: ImgAsset.saveIconActive,
            title: Text(
              S.of(context).SavedItems,
              style: AppFontStyle(fontSize: 19, fontWeight: FontWeight.bold)
                  .getFontStyle(),
            ),
            body: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: GWidgetServicesPick(
                      texts: texts(context),
                      onPress: (index) {
                        setState(() {
                          chosenIndex = index;
                        });
                      },
                      chosenIndex: chosenIndex),
                ),
                chosenIndex == 0
                    ? widget.propList.isEmpty
                        ? Expanded(child: SaveWidgetEmpty())
                        : PropWidgetListView(
                            propList: widget.propList,
                            isEnd: true,
                            onEnd: () => null,
                            isLoading: widget.isLoading,
                          )
                    : chosenIndex == 1
                        ? SalonsScr(
                            salonList: widget.salonsList,
                            isSalonLoading: widget.isLoading,
                            isSalonEnd: true)
                        : chosenIndex == 2
                            ? widget.carList.isEmpty
                                ? Expanded(child: SaveWidgetEmpty())
                                : Expanded(
                                    child: CarsWidgetList(
                                      cars: widget.carList,
                                      isLoading: widget.isLoading,
                                    ),
                                  )
                            : chosenIndex == 3
                                ? state.pharmSaveList.isEmpty &&
                                        state.clinicSaveList.isEmpty &&
                                        state.doctorSaveList.isEmpty &&
                                        state.nurseSaveList.isEmpty
                                    ? Expanded(child: SaveWidgetEmpty())
                                    : Expanded(
                                        child: ListView.separated(
                                          padding: EdgeInsets.only(bottom: 30),
                                          itemCount:
                                              state.pharmSaveList.length +
                                                  state.clinicSaveList.length +
                                                  state.doctorSaveList.length +
                                                  state.nurseSaveList.length+
                                                  state.laboratorySaveList.length+
                                                  state.radiologySaveList.length,
                                          itemBuilder: (context, index) {
                                            return index <
                                                    state.pharmSaveList.length
                                                ? Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 20.0,
                                                        right: 20,
                                                        top: 10),
                                                    child: SizedBox(
                                                        width: 250,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      10.0),
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              Navigator.of(
                                                                      context)
                                                                  .push(
                                                                      MaterialPageRoute(
                                                                builder:
                                                                    (context) {
                                                                  return PharmacyInfoScr(
                                                                      id:
                                                                          businessToSpecificModel(
                                                                              state.pharmSaveList[index]).id);
                                                                },
                                                              ));
                                                            },
                                                            child:
                                                                HealthcareStartDetails(
                                                              pharmacy: businessToSpecificModel(
                                                                  state.pharmSaveList[
                                                                      index]),
                                                              fromSearch: true,
                                                            ),
                                                          ),
                                                        )))
                                                : index <
                                                        (state.pharmSaveList
                                                                .length +
                                                            state.clinicSaveList
                                                                .length)
                                                    ? Padding(
                                                        padding: EdgeInsets.only(
                                                            left: 20.0,
                                                            right: 20,
                                                            top: 10),
                                                        child: SizedBox(
                                                            width: 250,
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10.0),
                                                              child:
                                                                  GestureDetector(
                                                                onTap: () {
                                                                  Navigator.of(context).push(MaterialPageRoute(
                                                                      builder: (context) => ClinicInfoScr(
                                                                        id: int.parse(
                                                                          businessToSpecificModel(state.clinicSaveList[index - state.pharmSaveList.length]).id.toString(),
                                                                        ),
                                                                        clinic: null,
                                                                      )));

                                                                },
                                                                child:
                                                                    HealthcareStartDetails(
                                                                  clinic: businessToSpecificModel(state
                                                                          .clinicSaveList[
                                                                      index -
                                                                          state
                                                                              .pharmSaveList
                                                                              .length]),
                                                                  fromSearch:
                                                                      true,
                                                                ),
                                                              ),
                                                            )))
                                                    : index <
                                                            (state
                                                                    .pharmSaveList
                                                                    .length +
                                                                state
                                                                    .clinicSaveList
                                                                    .length +
                                                                state
                                                                    .doctorSaveList
                                                                    .length)
                                                        ? Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 20.0,
                                                                    right: 20,
                                                                    top: 10),
                                                            child: SizedBox(
                                                                width: 250,
                                                                child: Padding(
                                                                    padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10.0),
                                                                    child: GestureDetector(
                                                                        onTap: () {
                                                                          Navigator.of(context)
                                                                              .push(MaterialPageRoute(
                                                                            builder:
                                                                                (context) {
                                                                              return DoctorInfoScr(doctor: state.doctorSaveList[index - (state.pharmSaveList.length + state.clinicSaveList.length)]);
                                                                            },
                                                                          ));
                                                                        },
                                                                        child: DoctorStartDetails(
                                                                            doctor: state.doctorSaveList[index - (state.pharmSaveList.length + state.clinicSaveList.length)],
                                                                            fromSearch: true,
                                                                            onBook: () {
                                                                              Navigator.of(context).push(
                                                                                MaterialPageRoute(
                                                                                  builder: (context) {
                                                                                    return DoctorInfoScr(doctor: state.doctorSaveList[index - (state.pharmSaveList.length + state.clinicSaveList.length)]);
                                                                                  },
                                                                                ),
                                                                              );
                                                                            }))
                                                                    /*GestureDetector(
                      onTap: () {
                        Navigator.of(context)
                            .push(MaterialPageRoute(
                          builder: (context) {
                            return ClinicInfoScr(
                                clinic: businessToSpecificModel(
                                    state.clinicSaveList[
                                    index]));
                          },
                        ));
                      },
                      child: HealthcareDetails(
                        healthcareItem:
                        state.clinicSaveList[index],
                      )),*/
                                                                    )))
                                                        :
                                            index <
                                                (state
                                                    .pharmSaveList
                                                    .length +
                                                    state
                                                        .clinicSaveList
                                                        .length +
                                                    state
                                                        .doctorSaveList
                                                        .length+
                                                    state
                                                        .nurseSaveList
                                                        .length)
                                                ?
                                            Padding(
                                                            padding: EdgeInsets.only(left: 20.0, right: 20, top: 10),
                                                            child: SizedBox(
                                                                width: 250,
                                                                child: Padding(
                                                                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                                                    child: GestureDetector(
                                                                        onTap: () {
                                                                          Navigator.of(context)
                                                                              .push(MaterialPageRoute(
                                                                            builder:
                                                                                (context) {
                                                                              return DoctorInfoScr(doctor: state.nurseSaveList[index - (state.pharmSaveList.length + state.clinicSaveList.length + state.doctorSaveList.length)]);
                                                                            },
                                                                          ));
                                                                        },
                                                                        child: DoctorStartDetails(
                                                                            doctor: state.nurseSaveList[index - (state.pharmSaveList.length + state.clinicSaveList.length + state.doctorSaveList.length)],
                                                                            fromSearch: true,
                                                                            onBook: () {
                                                                              Navigator.of(context).push(
                                                                                MaterialPageRoute(
                                                                                  builder: (context) {
                                                                                    return DoctorInfoScr(doctor: state.nurseSaveList[index - (state.pharmSaveList.length + state.clinicSaveList.length + state.doctorSaveList.length)]);
                                                                                  },
                                                                                ),
                                                                              );
                                                                            }))
                                                                    /*GestureDetector(
                      onTap: () {
                        Navigator.of(context)
                            .push(MaterialPageRoute(
                          builder: (context) {
                            return ClinicInfoScr(
                                clinic: businessToSpecificModel(
                                    state.clinicSaveList[
                                    index]));
                          },
                        ));
                      },
                      child: HealthcareDetails(
                        healthcareItem:
                        state.clinicSaveList[index],
                      )),*/
                                                                    )))
                                                :
                                            index <
                                                (state
                                                    .pharmSaveList
                                                    .length +
                                                    state
                                                        .clinicSaveList
                                                        .length +
                                                    state
                                                        .doctorSaveList
                                                        .length+
                                                    state
                                                        .nurseSaveList
                                                        .length+
                                                    state
                                                        .laboratorySaveList
                                                        .length)
                                                ?
                                            Padding(
                                                padding: EdgeInsets.only(left: 20.0, right: 20, top: 10),
                                                child: SizedBox(
                                                    width: 250,
                                                    child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                                        child: GestureDetector(
                                                            onTap: () {
                                                              Navigator.of(context)
                                                                  .push(MaterialPageRoute(
                                                                builder:
                                                                    (context) {
                                                                  return LaboratoryInfoScr(laboratoryId: state.laboratorySaveList[index - (state.pharmSaveList.length +
                                                                      state.clinicSaveList.length
                                                                      + state.doctorSaveList.length  + state.nurseSaveList.length)].id);
                                                                },
                                                              ));
                                                            },
                                                            child: HealthcareTypedStartDetails(
                                                                laboratory: state.laboratorySaveList[index - (
                                                                    state.pharmSaveList.length +
                                                                    state.clinicSaveList.length +
                                                                    state.doctorSaveList.length
                                                                + state.nurseSaveList.length)],
                                                                fromSearch: true,
                                                               ))

                                                    ))):
                                            Padding(
                                                padding: EdgeInsets.only(left: 20.0, right: 20, top: 10),
                                                child: SizedBox(
                                                    width: 250,
                                                    child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                                        child: GestureDetector(
                                                            onTap: () {
                                                              Navigator.of(context)
                                                                  .push(MaterialPageRoute(
                                                                builder:
                                                                    (context) {
                                                                  return RadiologyInfoScr(radiologyId: state.radiologySaveList[
                                                                    index - (state.pharmSaveList.length +
                                                                      state.clinicSaveList.length
                                                                      + state.doctorSaveList.length
                                                                        + state.nurseSaveList.length
                                                                        + state.laboratorySaveList.length)].id);
                                                                },
                                                              ));
                                                            },
                                                            child: HealthcareTypedStartDetails(
                                                              radiology: state.radiologySaveList[index - (
                                                                  state.pharmSaveList.length +
                                                                      state.clinicSaveList.length +
                                                                      state.doctorSaveList.length
                                                                      + state.nurseSaveList.length

                                                                      + state.laboratorySaveList.length)],
                                                              fromSearch: true,
                                                            ))

                                                    )))
                                            ;
                                          },
                                          separatorBuilder:
                                              (BuildContext context,
                                                  int index) {
                                            return SizedBox(
                                              height: 20,
                                            );
                                          },
                                        ),
                                      )
                                : widget.servicesList.isEmpty &&
                                        !widget.isLoading
                                    ? Expanded(child: SaveWidgetEmpty())
                                    : HsWidgetServicesList(
                                        loading: widget.isLoading,
                                        onEnd: () => null,
                                        isEnd: true,
                                        services: widget.servicesList,
                                        padding: EdgeInsets.all(20))
              ],
            ),
          );
        });
  }
}
