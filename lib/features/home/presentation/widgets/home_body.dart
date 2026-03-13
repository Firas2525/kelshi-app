import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';

import 'package:super_app/core/params/params_model.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_salons_uc.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/save/presentation/controller/save_bloc.dart';
import 'package:super_app/features/trip/presentation/screens/trip_scr.dart';
import '../../../../core/general_widgets/g_widget_bottom_navi.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../generated/l10n.dart';
import '../../../filters/presentation/screens/filters_screen.dart';
import '../../../healthcare/domain/usecases/get_clinics_uc.dart';
import '../../../healthcare/domain/usecases/get_doctors.dart';
import '../../../healthcare/domain/usecases/get_laboratory_uc.dart';
import '../../../healthcare/domain/usecases/get_nurses.dart';
import '../../../healthcare/domain/usecases/get_pharmacies_uc.dart';
import '../../../healthcare/domain/usecases/get_radiology_uc.dart';
import '../../../healthcare/presentation/controller/healthcare_bloc.dart';
import '../../../healthcare/presentation/screens/phramacy_scr.dart';
import '../../../property/presentation/widgets/property_card/prop_widget_list_view.dart';
import '../../../salon/presentation/screens/salon_categ_scr.dart';
import '../../../salon/presentation/screens/salons_scr.dart';
import '../../data/models/business_model/business_model.dart';
import '../../data/models/category_model.dart';
import '../../data/models/prop_model/prop_model.dart';
import '../controller/home_bloc.dart';
import 'home_top_widgets/home_widget_top.dart';

class HomeBody extends StatefulWidget {
  const HomeBody({
    super.key,
    required this.propList,
    required this.pharmList,
    required this.clinicList,
    required this.salonList,
    required this.isPropLoading,
    required this.isPharmLoading,
    required this.isClinicLoading,
    required this.isSalonLoading,
    required this.categories,
    required this.isSalonEnd,
    required this.indexService,
  });

  final bool isPropLoading;
  final bool isPharmLoading;
  final bool isClinicLoading;
  final bool isSalonLoading;

  final List<PropModel> propList;
  final List<BusinessModel> pharmList;
  final List<BusinessModel> clinicList;
  final List<SalonModel> salonList;
  final bool isSalonEnd;
  final Map<String, List<CategoryModel>> categories;
  final int? indexService;

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  int currentPage = 0; // 0-> properties 1-> trips
  bool isList = false;
  String titleGrid = '';
  HealthcareType? healthcareType;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    if (context.read<HomeBloc>().state.categories.values.isEmpty) {
      context
          .read<HomeBloc>()
          .add(GetCategoriesEvent(noParameters: NoParameters()));
    }

    if (context.read<HomeBloc>().state.pharmSaveList.isEmpty &&
        context.read<HomeBloc>().state.clinicSaveList.isEmpty &&
        App.userModel.token != null) {
      context
          .read<HomeBloc>()
          .add(GetSaveItemsEvent(noParameters: NoParameters()));
    }

    if (context.read<SaveBloc>().state.propSaveList.isEmpty &&
        App.userModel.token != null) {
      context
          .read<SaveBloc>()
          .add(GetSavePropEvent(noParameters: NoParameters()));
    }

    if (widget.indexService != null) {
      currentPage = widget.indexService!;
      if (currentPage == 2) {
        context.read<HomeBloc>().add(GetSalonEvent(
            getSalonParameters: GetSalonsParameters(
                paramsModel: context.read<HomeBloc>().state.salonParamsModel)));
      }
    }
    super.initState();
  }

  void getSalonList(dynamic parameters, {String? title}) {
    if (!isList) {
      setState(() {
        isList = true;
        titleGrid = title ?? S.of(context).SearchFilters;
      });
    }
    context.read<HomeBloc>().add(GetSalonEvent(getSalonParameters: parameters));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      key: _scaffoldKey,
      drawer: Drawer(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
        child: FiltersScreen(
          objectType: currentPage == 2
              ? ObjectType.salon
              : currentPage == 0
                  ? ObjectType.property
                  : ObjectType.healthcare,
          hideSubcategoriesSalon: isList,
          onSave: currentPage == 0
              ? null
              : currentPage == 5
                  ? (parameters) {
                      context
                          .read<HomeBloc>()
                          .add(GetSalonEvent(getSalonParameters: parameters));
                    }
                  : currentPage == 2
                      ? (parameters) {
                          if (!isList) {
                            setState(() {
                              isList = true;
                              titleGrid = S.of(context).SearchFilters;
                            });
                          }
                          context.read<HomeBloc>().add(
                              GetSalonEvent(getSalonParameters: parameters));
                        }
                      : (parameters) {
                          if (!isList && parameters.healthcareType != null) {
                            setState(() {
                              isList = true;
                              titleGrid = S.of(context).SearchFilters;
                            });
                          }
                          healthcareType = parameters.healthcareType;
                          if (healthcareType == null) {
                            context.read<HealthcareBloc>().add(
                                GetPharmaciesEvent(
                                    getPharmaciesParameters:
                                        GetPharmaciesParameters(
                                            paramsModel:
                                                parameters.paramsModel)));
                            context.read<HealthcareBloc>().add(GetClinicsEvent(
                                getClinicsParameters: GetClinicsParameters(
                                    paramsModel: parameters.paramsModel)));
                            context.read<HealthcareBloc>().add(GetDoctorsEvent(
                                getDoctorsParameters: GetDoctorsParameters(
                                    paramsModel: parameters.paramsModel)));
                            context.read<HealthcareBloc>().add(GetNursesEvent(
                                getNursesParameters: GetNursesParameters(
                                    paramsModel: parameters.paramsModel)));
                            context.read<HealthcareBloc>().add(
                                GetHospitalsEvent(
                                    getHospitalsParameters:
                                        GetHospitalsParameters(
                                            paramsModel:
                                                parameters.paramsModel)));
                            context.read<HealthcareBloc>().add(
                                GetLaboratoriesEvent(
                                    getLaboratoryParameters:
                                        GetLaboratoryParameters(
                                            paramsModel:
                                                parameters.paramsModel)));
                            context.read<HealthcareBloc>().add(
                                GetRadiologiesEvent(
                                    getRadiologyParameters:
                                        GetRadiologyParameters(
                                            paramsModel:
                                                parameters.paramsModel)));
                          } else {
                            healthcareType == HealthcareType.doctor
                                ? context.read<HealthcareBloc>().add(
                                    GetDoctorsEvent(
                                        getDoctorsParameters: parameters))
                                : healthcareType == HealthcareType.nurse
                                    ? context.read<HealthcareBloc>().add(
                                        GetNursesEvent(
                                            getNursesParameters: parameters))
                                    : healthcareType == HealthcareType.hospital
                                        ? context.read<HealthcareBloc>().add(
                                            GetHospitalsEvent(
                                                getHospitalsParameters:
                                                    parameters))
                                        :healthcareType == HealthcareType.laboratory
                                        ? context.read<HealthcareBloc>().add(
                                            GetLaboratoriesEvent(
                                                getLaboratoryParameters:
                                                    parameters))
                                        :healthcareType == HealthcareType.radiology
                                        ? context.read<HealthcareBloc>().add(
                                            GetRadiologiesEvent(
                                                getRadiologyParameters:
                                                    parameters))
                                        : healthcareType ==
                                                HealthcareType.pharmacy
                                            ? context
                                                .read<HealthcareBloc>()
                                                .add(GetPharmaciesEvent(
                                                    getPharmaciesParameters:
                                                        parameters))
                                            : context
                                                .read<HealthcareBloc>()
                                                .add(GetClinicsEvent(
                                                    getClinicsParameters:
                                                        parameters));
                          }
                        },
          onSaveAdd: () {
            if (!isList) {
              setState(() {
                isList = true;
                titleGrid = S.of(context).SearchFilters;
              });
            }
          },
          onReset: () {
            context.read<HomeBloc>().add(GetSalonEvent(
                getSalonParameters: GetSalonsParameters(
                    paramsModel: ParamsModel(
                        objectType: ObjectType.salon,
                        isEnd: false,
                        page: 1,
                        rowCount: App.rowCountHttp))));
          },
        ),
      ),
      body: WillPopScope(
        onWillPop: () async {
          if (currentPage == 4) {
            if (context.read<HealthcareBloc>().state.healthcareType == null) {
              return true;
            } else {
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
                      paramsModel:
                      ParamsModel(isEnd: false, page: 1,))));
              context.read<HealthcareBloc>().add(GetRadiologiesEvent(
                  getRadiologyParameters: GetRadiologyParameters(
                      paramsModel:
                      ParamsModel(isEnd: false, page: 1))));
            }
          } else if (isList) {
            setState(() {
              isList = false;
            });
          } else {
            Navigator.pop(context);
          }
          return false;
        },
        child: SafeArea(
          top: true,
          left: false,
          right: false,
          child: Column(
            children: [
              HomeWidgetTop(
                isList: isList,
                title: titleGrid,
                chosenIndex: currentPage,
                onBack: () {
                  if (!isList && currentPage == 2) {
                    Navigator.pop(context);
                  } else {
                    setState(() {
                      isList = false;
                    });
                  }
                },
                onDrawer: () {
                  _scaffoldKey.currentState?.openDrawer();
                },
                onPress: (index) {
                  if (index == 0) {
                    if (currentPage != index) {
                      setState(() {
                        isList = false;
                        currentPage = index;
                      });
                    }
                  }
                  if (index == 1) {
                    if (currentPage != index) {
                      setState(() {
                        currentPage = index;
                      });
                    }
                  }
                  if (index == 2) {
                    if (currentPage != index) {
                      context.read<HomeBloc>().add(GetSalonEvent(
                          getSalonParameters: GetSalonsParameters(
                              paramsModel: context
                                  .read<HomeBloc>()
                                  .state
                                  .salonParamsModel)));
                      setState(() {
                        currentPage = index;
                      });
                    }
                  }
                  if (index == 3) {
                    if (currentPage != index) {
                      setState(() {
                        currentPage = index;
                      });
                    }
                  }
                  if (index == 4) {
                    if (currentPage != index) {
                      setState(() {
                        currentPage = index;
                      });
                    }
                  }
                },
              ),
              if (currentPage == 0)
                PropWidgetListView(
                  propList: widget.propList,
                  isEnd: context
                      .read<HomeBloc>()
                      .state
                      .getPropParamters
                      .paramsModel
                      .isEnd,
                  onEnd: () {
                    context.read<HomeBloc>().add(GetPropEvent(
                        getPropParamters:
                            context.read<HomeBloc>().state.getPropParamters));
                  },
                  isLoading: widget.isPropLoading,
                  onCatePressed: (title) {
                    setState(() {
                      isList = true;
                      titleGrid = title;
                    });
                  },
                  categories: widget.categories,
                  isList: isList,
                ),
              if (currentPage == 1) Expanded(child: TripScr()),
              if (currentPage == 2)
                isList
                    ? SalonsScr(
                        salonList: widget.salonList,
                        isSalonLoading: widget.isSalonLoading,
                        isSalonEnd: widget.isSalonEnd)
                    : SalonCategScr(
                        onCategoryPicked: (parameters, {title}) {
                          getSalonList(parameters, title: title);
                        },
                      ),
              if (currentPage == 4)
                Expanded(
                    child: PharmacyScr(isList: isList, healthcareType: null)),
              GWidgetBottomNavi()
            ],
          ),
        ),
      ),
    );
  }
}
