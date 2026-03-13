import 'dart:developer';
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:super_app/features/healthcare/data/models/laboratory_model.dart';
import 'package:super_app/features/healthcare/data/models/radiology_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_uc.dart';
import 'package:super_app/features/healthcare/presentation/screens/laboratory_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/radiology_info_scr.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/core/params/params_model.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/presentation/widgets/cars_widget_card.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_doctors.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_nurses.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_pharmacies_uc.dart';
import 'package:super_app/features/healthcare/presentation/controller/healthcare_bloc.dart';
import 'package:super_app/features/healthcare/presentation/screens/clinic_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/doctor_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/screens/hospital_info_scr.dart';
import 'package:super_app/features/healthcare/presentation/widgets/clinics_widgets/clinic_details.dart';
import 'package:super_app/features/healthcare/presentation/widgets/hospital_cards.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_salons_uc.dart';
import 'package:super_app/features/property/presentation/widgets/property_card/prop_widget_list_view.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import 'package:super_app/features/salon/presentation/widgets/salon_widget_card.dart';
import 'package:super_app/features/search/data/models/latest_search_model.dart';
import 'package:super_app/features/search/data/models/popular_search_model.dart';
import 'package:super_app/features/search/domain/usecases/sent_keyword_uc.dart';
import 'package:super_app/features/search/presentation/controller/search_bloc.dart';
import 'package:super_app/features/search/data/models/suggestion_model.dart';
import 'package:super_app/features/search/presentation/widgets/search_widget_latest_pop.dart';
import 'package:super_app/features/start/presentation/widgets/doctor_start_widget_card.dart';
import 'package:super_app/features/start/presentation/widgets/healthcare_typed_start_details.dart';
import 'package:super_app/features/start/presentation/widgets/hs_start_listing_card.dart';
import 'package:super_app/features/start/presentation/widgets/property_start_card.dart';
import 'package:super_app/features/start/presentation/widgets/salon_start_widget_card.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../../core/general_widgets/g_widget_app_bar.dart';
import '../../../../core/general_widgets/g_widget_search_txt_field.dart';
import 'package:super_app/core/general_widgets/g_widget_safe_pagination.dart';
import '../../../../core/usecase/base_use_case.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../cars/data/models/car_model/car_model.dart';
import '../../../cars/presentation/widgets/cars_widget_list.dart';
import '../../../cart/presentation/controller/cart_bloc.dart';
import '../../../healthcare/data/models/clinic_model.dart';
import '../../../healthcare/data/models/hospital_model.dart';
import '../../../healthcare/data/models/pharmacy_model.dart';
import '../../../healthcare/domain/usecases/get_clinics_uc.dart';
import '../../../healthcare/domain/usecases/get_healthcare.dart';
import '../../../healthcare/presentation/screens/pharmacy_info_scr.dart';
import '../../../healthcare/presentation/widgets/pharmacies_widgets/pharmacy_details.dart';
import '../../../start/presentation/widgets/car_start_listing_card.dart';
import '../../../start/presentation/widgets/healthcare_start_details.dart';

class SearchBody extends StatefulWidget {
  SearchBody(
      {super.key,
      required this.latest,
      required this.popular,
      required this.isLatestLoading,
      required this.isPopularLoading,
      required this.isSearchLoading,
      required this.propList,
      required this.objectType,
      required this.salonList,
      required this.pharmacyList,
      required this.hospitalsList,
      required this.clinicList,
      required this.radiologyList,
      required this.laboratoryList,
      required this.carList,
      this.initialKeyword,
      required this.searchHealthcareNumber,
      required this.doctorList,
      required this.nursesList});

  final List<LatestSearchModel> latest;
  final List<PopularSearchModel> popular;
  final List<PropModel> propList;
  final List<SalonModel> salonList;
  List<Hospital> hospitalsList;
  final ObjectType? objectType;
  final bool isLatestLoading;
  final bool isPopularLoading;
  final bool isSearchLoading;
  final int searchHealthcareNumber;
  List<PharmacyModel> pharmacyList;
  List<ClinicModel> clinicList;
  List<DoctorModel> doctorList;
  List<DoctorModel> nursesList;
  List<RadiologyModel> radiologyList;
  List<LaboratoryModel> laboratoryList;
  final List<CarModel> carList;
  final String? initialKeyword;

  @override
  State<SearchBody> createState() => _SearchBodyState();
}

class _SearchBodyState extends State<SearchBody> with RouteAware {
  TextEditingController controller = TextEditingController();
  String keyword = '';
  bool isFilters = false;
  Timer? _suggestionsDebounce;

  // Keys and positioning for overlay suggestions
  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _searchFieldKey = GlobalKey();
  double _suggestionsTop = 0.0;
  OverlayEntry? _overlayEntry;
  List<SuggestionModel> _inlineSuggestions = [];

  // Prevent showing suggestions that are stale after a submit
  bool _allowSuggestions = true;

  @override
  void dispose() {
    _removeOverlay();
    _suggestionsDebounce?.cancel();
    controller.dispose();
    try {
      App.routeObserver.unsubscribe(this);
    } catch (_) {}
    super.dispose();
  }

  @override
  void didPushNext() {
    _removeOverlay();
  }

  void _removeOverlay() {
    try {
      _overlayEntry?.remove();
    } catch (_) {}
    _overlayEntry = null;
    if (_inlineSuggestions.isNotEmpty) {
      setState(() {
        _inlineSuggestions = [];
      });
    }
  }

  void _updateSuggestionPos() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final stackBox =
          _stackKey.currentContext?.findRenderObject() as RenderBox?;
      final fieldBox =
          _searchFieldKey.currentContext?.findRenderObject() as RenderBox?;
      if (stackBox != null && fieldBox != null) {
        final fieldOffset =
            fieldBox.localToGlobal(Offset.zero, ancestor: stackBox);
        final newTop = fieldOffset.dy + fieldBox.size.height;
        if (!mounted) return;
        setState(() {
          _suggestionsTop = newTop;
        });
      }
    });
  }

  void _showOverlay(List<SuggestionModel> suggestions) {
    _removeOverlay();

    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) {
      // do not show suggestions if this route is not active
      return;
    }

    final fieldBox =
        _searchFieldKey.currentContext?.findRenderObject() as RenderBox?;
    final overlay =
        Overlay.of(context)?.context.findRenderObject() as RenderBox?;
    if (fieldBox != null && overlay != null) {
      final fieldOffset =
          fieldBox.localToGlobal(Offset.zero, ancestor: overlay);
      final left = fieldOffset.dx;
      final top = fieldOffset.dy + fieldBox.size.height;
      final width = fieldBox.size.width;
      final maxHeight = min(280.0, MediaQuery.of(context).size.height * 0.5);

      _overlayEntry = OverlayEntry(builder: (context) {
        return Positioned(
          left: left,
          top: top,
          width: width,
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              height: maxHeight,
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListView.separated(
                padding: EdgeInsets.zero,
                physics: ClampingScrollPhysics(),
                itemCount: suggestions.length,
                separatorBuilder: (_, __) => Divider(height: 1),
                itemBuilder: (context, index) {
                  final s = suggestions[index];
                  return ListTile(
                    title: Text(s.keyword),
                    trailing: Text('${s.count}'),
                    onTap: () {
                      _removeOverlay();
                      controller.text = s.keyword;
                      setState(() {
                        keyword = s.keyword;
                      });
                      try {
                        context.read<SearchBloc>().add(ClearSuggestionsEvent());
                      } catch (_) {}
                      search(s.keyword, true);
                      FocusScope.of(context).unfocus();
                    },
                  );
                },
              ),
            ),
          ),
        );
      });
    }

    try {
      if (_overlayEntry != null && (ModalRoute.of(context)?.isCurrent ?? true))
        Overlay.of(context)?.insert(_overlayEntry!);
      return;
    } catch (e) {}

    // fallback inline
    final routeNow = ModalRoute.of(context);
    if (routeNow != null && !routeNow.isCurrent) return;

    setState(() {
      _inlineSuggestions = suggestions;
    });
    _updateSuggestionPos();
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  GetPropParamters propParamters =
      GetPropParamters(paramsModel: ParamsModel(isEnd: false));

  ParamsModel paramsModel =
      ParamsModel(isEnd: false, page: 1, objectType: ObjectType.salon);

  // GetSalonsParameters salonsParameters =
  //     GetSalonsParameters(paramsModel: ParamsModel(isEnd: false, page: 1));

  void search(String keyword, bool reset) {
    _suggestionsDebounce?.cancel();
    _removeOverlay();
    _allowSuggestions = false;
    try {
      context.read<SearchBloc>().add(ClearSuggestionsEvent());
    } catch (_) {}
    if (widget.objectType == null) {
      print("1111111111100");
      context.read<SearchBloc>().add(GetSearchEvent(
          sentKeywordParameters:
              SentKeywordParameters(keyWord: keyword, page: 1, isEnd: false)));
    } else {
      switch (widget.objectType) {
        case ObjectType.property:
          propParamters = propParamters.copyWith(
              keyword: keyword,
              paramsModel: reset
                  ? ParamsModel(isEnd: false, page: 1, rowCount: null)
                  : context.read<SearchBloc>().state.propParamsModel);
          context
              .read<SearchBloc>()
              .add(GetPropListSearchEvent(getPropParamters: propParamters));

        case ObjectType.salon:
          paramsModel = paramsModel.copyWith(keyword: keyword);

          context.read<SearchBloc>().add(GetSalonListSearchEvent(
              getSalonsParameters:
                  GetSalonsParameters(paramsModel: paramsModel)));

        case ObjectType.healthcare:
          print(paramsModel);
          paramsModel = paramsModel.copyWith(
            keyword: keyword,
          );
          print(paramsModel.healthcareType);
          if (paramsModel.healthcareType == null) {
            print("knknknkknkkknnkknnkn");
            context.read<SearchBloc>().add(GetSearchEvent(
                    sentKeywordParameters: SentKeywordParameters(
                  keyWord: keyword,
                  page: 1,
                  isEnd: false,
                  type: "healthcare",
                  params:
                      paramsModel.copyWith(objectType: ObjectType.healthcare),
                )));
          } else {
            if (paramsModel.healthcareType == HealthcareType.pharmacy) {
              context.read<SearchBloc>().add(GetPharmaciesListSearchEvent(
                  getPharmaciesParameters:
                      GetPharmaciesParameters(paramsModel: paramsModel)));
            } else if (paramsModel.healthcareType == HealthcareType.hospital) {
              context.read<SearchBloc>().add(GetHospitalsListSearchEvent(
                  getHospitalsParameters:
                      GetHospitalsParameters(paramsModel: paramsModel)));
            } else if (paramsModel.healthcareType == HealthcareType.doctor) {
              context.read<SearchBloc>().add(GetDoctorsListSearchEvent(
                  getDoctorsParameters:
                      GetDoctorsParameters(paramsModel: paramsModel)));
            } else if (paramsModel.healthcareType == HealthcareType.clinic) {
              context.read<SearchBloc>().add(GetClinicsListSearchEvent(
                  getClinicsParameters:
                      GetClinicsParameters(paramsModel: paramsModel)));
            } else if (paramsModel.healthcareType == HealthcareType.nurse) {
              context.read<SearchBloc>().add(GetNursesListSearchEvent(
                  getNursesParameters:
                      GetNursesParameters(paramsModel: paramsModel)));
            } else if (paramsModel.healthcareType ==
                HealthcareType.laboratory) {
              context.read<SearchBloc>().add(GetLaboratoriesListSearchEvent(
                  getLaboratoriesParameters:
                      GetLaboratoryParameters(paramsModel: paramsModel)));
            } else if (paramsModel.healthcareType == HealthcareType.radiology) {
              context.read<SearchBloc>().add(GetRadiologiesListSearchEvent(
                  getRadiologiesParameters:
                      GetRadiologyParameters(paramsModel: paramsModel)));
            }
          }

        case ObjectType.cars:
        case ObjectType.transport:
        case ObjectType.homeservices:
        case null:
      }
    }
  }

  @override
  void initState() {
    if (App.userModel.token != null) {
      /* if (context
          .read<CartBloc>()
          .state
          .cartContent
          .cartItems
          .isEmpty) {
        context.read<CartBloc>().add(GetCartItemsEvent());
      }*/
      context
          .read<SearchBloc>()
          .add(GetLatestSearchEvent(noParameters: NoParameters()));
    }

    // If the caller provided an initial keyword, prefill and trigger search
    if (widget.initialKeyword != null && widget.initialKeyword!.isNotEmpty) {
      controller = TextEditingController(text: widget.initialKeyword);
      keyword = widget.initialKeyword!;
      // Trigger a search for the initial keyword after frame
      WidgetsBinding.instance.addPostFrameCallback((_) {
        search(widget.initialKeyword!, true);
      });
    }

    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      App.routeObserver.subscribe(this, route);
    }
  }

  HealthcareType? searchHealthcareType = null;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    if (paramsModel.healthcareType != null) {
      if (paramsModel.healthcareType != HealthcareType.nurse) {
        widget.nursesList = [];
      }
      if (paramsModel.healthcareType != HealthcareType.doctor) {
        widget.doctorList = [];
      }
      if (paramsModel.healthcareType != HealthcareType.clinic) {
        widget.clinicList = [];
      }
      if (paramsModel.healthcareType != HealthcareType.pharmacy) {
        widget.pharmacyList = [];
      }
      if (paramsModel.healthcareType != HealthcareType.hospital) {
        widget.hospitalsList = [];
      }
      if (paramsModel.healthcareType != HealthcareType.radiology) {
        widget.radiologyList = [];
      }
      if (paramsModel.healthcareType != HealthcareType.laboratory) {
        widget.laboratoryList = [];
      }
    }
    return GWidgetAppBar(
        isDrawer: widget.objectType == null ? false : true,
        scaffoldKey: _scaffoldKey,
        objectType: widget.objectType,
        onReset: () {
          setState(() {
            isFilters = false;
            propParamters =
                GetPropParamters(paramsModel: ParamsModel(isEnd: false));
            paramsModel = ParamsModel(
                isEnd: false, objectType: ObjectType.salon, page: 1);
          });
          search(controller.text, true);
          Navigator.pop(context);
        },
        onSaveFilters: (paramters) {
          setState(() {
            isFilters = true;
            switch (widget.objectType) {
              case ObjectType.property:
                propParamters = paramters;
              case ObjectType.healthcare:
                var data;
                if (paramters.healthcareType == null) {
                  data = (paramters as GetHealthcareParameters);
                } else if (paramters.healthcareType ==
                    HealthcareType.pharmacy) {
                  data = (paramters as GetPharmaciesParameters);
                } else if (paramters.healthcareType == HealthcareType.clinic) {
                  data = (paramters as GetClinicsParameters);
                } else if (paramters.healthcareType == HealthcareType.doctor) {
                  data = (paramters as GetDoctorsParameters);
                } else if (paramters.healthcareType == HealthcareType.nurse) {
                  data = (paramters as GetNursesParameters);
                } else if (paramters.healthcareType ==
                    HealthcareType.hospital) {
                  data = (paramters as GetHospitalsParameters);
                } else if (paramters.healthcareType ==
                    HealthcareType.radiology) {
                  data = (paramters as GetRadiologyParameters);
                } else if (paramters.healthcareType ==
                    HealthcareType.laboratory) {
                  data = (paramters as GetLaboratoryParameters);
                }
                paramsModel = paramsModel.copyWith(
                    cityID: data.paramsModel.cityID,
                    subCategoryID: data.paramsModel.subCategoryID,
                    maxDistance: data.paramsModel.maxDistance,
                    isEnd: false,
                    page: 1,
                    healthcareType: paramters.healthcareType);

                searchHealthcareType = paramsModel.healthcareType;
              case ObjectType.salon:
                final data = (paramters as GetSalonsParameters);
                paramsModel = paramsModel.copyWith(
                  cityID: data.paramsModel.cityID,
                  subCategoryID: data.paramsModel.subCategoryID,
                  isEnd: false,
                  page: 1,
                );
              case ObjectType.cars:
              case ObjectType.transport:
              case ObjectType.homeservices:
              case null:
                print("aaaaaaaaaa");
            }
          });
          search(controller.text, true);
        },
        titleWidget: Expanded(child: Builder(builder: (ctx) {
          final hasSearchBloc = context
                  .findAncestorWidgetOfExactType<BlocProvider<SearchBloc>>() !=
              null;

          Widget stack = Stack(
            key: _stackKey,
            alignment: Alignment.bottomCenter,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Container(
                      key: _searchFieldKey,
                      child: GWidgetSearchTxtField(
                          showFilters: widget.objectType == null ? false : true,
                          onSubmitted: (value) {
                            if (value.isNotEmpty) {
                              search(controller.text, true);
                            }
                            setState(() {
                              keyword = controller.text;
                            });
                          },
                          onChanged: (value) {
                            setState(() {
                              keyword = value;
                              // user is typing again, allow suggestions
                              _allowSuggestions = true;
                            });
                            _suggestionsDebounce?.cancel();
                            _suggestionsDebounce =
                                Timer(const Duration(milliseconds: 300), () {
                              final hasBlocInner =
                                  context.findAncestorWidgetOfExactType<
                                          BlocProvider<SearchBloc>>() !=
                                      null;
                              if (value.trim().length >= 3) {
                                if (hasBlocInner) {
                                  // remove any previous overlay before new request
                                  _removeOverlay();
                                  print(paramsModel.healthcareType);
                                  context.read<SearchBloc>().add(
                                      GetSuggestionsEvent(
                                          getSuggestionsUcParameters:
                                              GetSuggestionsUcParameters(
                                                  keyWord: value,
                                                  type: widget.objectType ==
                                                          ObjectType.property
                                                      ? "properties"
                                                      : widget.objectType ==
                                                              ObjectType
                                                                  .healthcare
                                                  && paramsModel.healthcareType==
                                                          null
                                                          ? "healthcare" :
                                                  widget.objectType ==
                                                              ObjectType
                                                                  .healthcare
                                                  && paramsModel.healthcareType==
                                                          HealthcareType.pharmacy
                                                          ? "pharmacy"
                                                      : widget.objectType ==
                                                              ObjectType
                                                                  .healthcare
                                                  && paramsModel.healthcareType==
                                                          HealthcareType.clinic

                                                      ? "clinic"
                                                      : widget.objectType ==
                                                              ObjectType
                                                                  .healthcare
                                                  && paramsModel.healthcareType==
                                                               HealthcareType.doctor ?
                                                  "doctor" :
                                                  widget.objectType ==
                                                              ObjectType
                                                                  .healthcare
                                                  && paramsModel.healthcareType==
                                                      HealthcareType.nurse
                                                          ? "nurse"
                                                      : widget.objectType ==
                                                              ObjectType
                                                                  .healthcare
                                                  && paramsModel.healthcareType==
                                                          HealthcareType.hospital
                                                          ? "hospital" :
                                                  widget.objectType ==
                                                              ObjectType
                                                                  .healthcare
                                                  && paramsModel.healthcareType==
                                                          HealthcareType.laboratory
                                                          ? "Laboratory" : widget.objectType ==
                                                              ObjectType
                                                                  .healthcare
                                                  && paramsModel.healthcareType==
                                                          HealthcareType.radiology
                                                          ? "radiology"
                                                          : widget.objectType ==
                                                                  ObjectType
                                                                      .salon
                                                              ? "salon"
                                                              : widget.objectType ==
                                                                      ObjectType
                                                                          .homeservices
                                                                  ? "home_services"
                                                                  : widget.objectType ==
                                                                          ObjectType
                                                                              .cars
                                                                      ? "cars"
                                                                      : null)));
                                }
                              } else {
                                if (hasBlocInner) {
                                  context
                                      .read<SearchBloc>()
                                      .add(ClearSuggestionsEvent());
                                }
                              }
                            });
                          },
                          prefix: keyword.isNotEmpty
                              ? InkWell(
                                  onTap: () {
                                    setState(() {
                                      controller.clear();
                                      keyword = '';
                                    });
                                  },
                                  child: Icon(
                                    Icons.clear,
                                    size: 24,
                                    color:
                                        isLight ? Colors.black : Colors.white,
                                  ),
                                )
                              : null,
                          openDrawer: () {
                            // ensure suggestions are blocked and overlays removed before opening filters
                            setState(() {
                              _allowSuggestions = false;
                            });
                            _removeOverlay();
                            try {
                              context
                                  .read<SearchBloc>()
                                  .add(ClearSuggestionsEvent());
                            } catch (_) {}
                            _scaffoldKey.currentState?.openDrawer();
                          },
                          controller: controller),
                    ),
                  ),
                ],
              ),

              // Inline fallback suggestions (positioned to avoid layout shifts)
              if (_inlineSuggestions.isNotEmpty)
                Positioned(
                  left: 10,
                  right: 10,
                  top: _suggestionsTop,
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      constraints: BoxConstraints(
                          maxHeight: min(
                              280.0, MediaQuery.of(context).size.height * 0.5)),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListView.separated(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: ClampingScrollPhysics(),
                        itemCount: _inlineSuggestions.length,
                        separatorBuilder: (_, __) => Divider(height: 1),
                        itemBuilder: (context, index) {
                          final s = _inlineSuggestions[index];
                          return ListTile(
                            title: Text(s.keyword),
                            trailing: Text('${s.count}'),
                            onTap: () {
                              _removeOverlay();
                              controller.text = s.keyword;
                              setState(() {
                                keyword = s.keyword;
                              });
                              try {
                                context
                                    .read<SearchBloc>()
                                    .add(ClearSuggestionsEvent());
                              } catch (_) {}
                              search(s.keyword, true);
                              FocusScope.of(context).unfocus();
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ),
            ],
          );

          if (hasSearchBloc) {
            return BlocListener<SearchBloc, SearchState>(
              listener: (context, state) {
                if (!_allowSuggestions) {
                  _removeOverlay();
                  return;
                }
                if (keyword.trim().length < 3) {
                  _removeOverlay();
                  return;
                }
                if (state.suggestionsRequestState == RequestState.loading) {
                  _removeOverlay();
                  return;
                }
                if (state.suggestions.isEmpty) {
                  _removeOverlay();
                  return;
                }
                _showOverlay(state.suggestions);
              },
              child: stack,
            );
          }

          return stack;
        })),
        widget: widget.isSearchLoading && widget.propList.isEmpty
            ? Center(
                child: GWidgetLoadingCircle(
                color: AppColors.primary,
              ))
            : keyword.isNotEmpty || isFilters
                ? widget.propList.isEmpty && widget.objectType == ObjectType.property ||
                        widget.salonList.isEmpty &&
                            widget.objectType == ObjectType.salon
                    ? Center(
                        child: Text(
                            S.of(context).NoItemsYet, //'No Items found!',
                            style: AppFontStyle(
                                    color: isLight
                                        ? Colors.black87
                                        : Colors.white60)
                                .getFontStyle()),
                      )
                    : widget.objectType == ObjectType.property
                        ? PropWidgetListView(
                            propList: widget.propList,
                            isEnd: context
                                .read<SearchBloc>()
                                .state
                                .propParamsModel
                                .isEnd,
                            onEnd: () {
                              search(keyword, false);
                            },
                            isExpanded: false,
                            isLoading: widget.isSearchLoading)
                        : widget.objectType == ObjectType.healthcare &&
                                searchHealthcareType == null
                            ? PublicHealthcareSearchResults()
                            : widget.objectType == ObjectType.healthcare
                                ? widget.searchHealthcareNumber != 0
                                    ? Center(
                                        child: CircularProgressIndicator(
                                          color: AppColors.primary,
                                        ),
                                      )
                                    : widget.pharmacyList.isEmpty &&
                                      widget.clinicList.isEmpty &&
                                      widget.nursesList.isEmpty &&
                                      widget.doctorList.isEmpty &&
                                      widget.hospitalsList.isEmpty&&
                                      widget.laboratoryList.isEmpty&&
                                      widget.radiologyList.isEmpty
                                        ? Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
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
                                                    color: isLight
                                                        ? Colors.black
                                                        : Colors.white),
                                              ),
                                            ],
                                          )
                                        : ListView.separated(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 20, horizontal: 20),
                                            shrinkWrap: true,
                                            separatorBuilder:
                                                (context, index) => SizedBox(
                                                      height: 15,
                                                    ),
                                            itemCount:
                                                widget.pharmacyList.length +
                                                widget.clinicList.length +
                                                widget.doctorList.length +
                                                widget.nursesList.length +
                                                widget.hospitalsList.length +
                                                widget.laboratoryList.length +
                                                widget.radiologyList.length,
                                            itemBuilder: (context, index) =>
                                                          index < widget.pharmacyList.length
                                                    ? GestureDetector(
                                                    onTap: () {
                                                      Navigator.of(context)
                                                          .push(
                                                              MaterialPageRoute(
                                                        builder: (context) {
                                                          return PharmacyInfoScr(
                                                              id: widget
                                                                  .pharmacyList[
                                                                      index]
                                                                  .id);
                                                        },
                                                      ));
                                                    },
                                                    child:
                                                        HealthcareStartDetails(
                                                      pharmacy: widget
                                                          .pharmacyList[index],
                                                      fromSearch: true,
                                                    ),
                                                  )
                                                        : index < widget.pharmacyList.length + widget.clinicList.length
                                                    ? GestureDetector(
                                                        onTap: () {
                                                          Navigator.of(context).push(
                                                              MaterialPageRoute(
                                                                  builder:
                                                                      (context) =>
                                                                          ClinicInfoScr(
                                                                            id: int.parse(
                                                                              widget.clinicList[index - widget.pharmacyList.length].id.toString(),
                                                                            ),
                                                                            clinic:
                                                                                null,
                                                                          )));
                                                        },
                                                        child:
                                                            HealthcareStartDetails(
                                                          clinic: widget
                                                                  .clinicList[
                                                              index -
                                                                  widget
                                                                      .pharmacyList
                                                                      .length],
                                                          fromSearch: true,
                                                        ),
                                                      )
                                                        : index < widget.pharmacyList.length + widget.clinicList.length + widget.doctorList.length
                                                    ? GestureDetector(
                                                            onTap: () {
                                                              Navigator.of(
                                                                      context)
                                                                  .push(
                                                                      MaterialPageRoute(
                                                                builder:
                                                                    (context) {
                                                                  return DoctorInfoScr(
                                                                      doctor: widget
                                                                              .doctorList[
                                                                          index -
                                                                              (widget.pharmacyList.length + widget.clinicList.length)]);
                                                                },
                                                              ));
                                                            },
                                                            child: DoctorStartDetails(
                                                                doctor: widget.doctorList[index - (widget.pharmacyList.length + widget.clinicList.length)],
                                                                fromSearch: true,
                                                                onBook: () {
                                                                  Navigator.of(
                                                                          context)
                                                                      .push(
                                                                          MaterialPageRoute(
                                                                    builder:
                                                                        (context) {
                                                                      return DoctorInfoScr(
                                                                          doctor:
                                                                              widget.doctorList[index - (widget.pharmacyList.length + widget.clinicList.length)]);
                                                                    },
                                                                  ));
                                                                }))
                                                        : index < widget.pharmacyList.length + widget.clinicList.length + widget.doctorList.length + widget.nursesList.length
                                                    ? GestureDetector(
                                                                onTap: () {
                                                                  Navigator.of(
                                                                          context)
                                                                      .push(
                                                                          MaterialPageRoute(
                                                                    builder:
                                                                        (context) {
                                                                      return DoctorInfoScr(
                                                                          doctor:
                                                                              widget.nursesList[index - (widget.pharmacyList.length + widget.clinicList.length + widget.doctorList.length)]);
                                                                    },
                                                                  ));
                                                                },
                                                                child: DoctorStartDetails(
                                                                    doctor: widget.nursesList[index - (widget.pharmacyList.length + widget.clinicList.length + widget.doctorList.length)],
                                                                    fromSearch: true,
                                                                    onBook: () {
                                                                      Navigator.of(
                                                                              context)
                                                                          .push(
                                                                              MaterialPageRoute(
                                                                        builder:
                                                                            (context) {
                                                                          return DoctorInfoScr(
                                                                              doctor: widget.doctorList[index - (widget.pharmacyList.length + widget.clinicList.length + widget.doctorList.length)]);
                                                                        },
                                                                      ));
                                                                    }))
                                                        : index < widget.pharmacyList.length + widget.clinicList.length + widget.doctorList.length+ widget.hospitalsList.length + widget.nursesList.length
                                                    ? GestureDetector(
                                                onTap: () {
                                                  Navigator.of(
                                                      context)
                                                      .push(
                                                      MaterialPageRoute(
                                                        builder:
                                                            (context) {
                                                          return HospitalInfoScr(
                                                              hospitalId: widget
                                                                  .hospitalsList[index - (widget.pharmacyList.length + widget.clinicList.length + widget.doctorList.length + widget.nursesList.length)]
                                                                  .id);
                                                        },
                                                      ));
                                                },
                                                child: HospitalStartDetails(
                                                  hospital: widget.hospitalsList[index -
                                                      (widget
                                                          .pharmacyList
                                                          .length +
                                                          widget
                                                              .clinicList
                                                              .length +
                                                          widget
                                                              .doctorList
                                                              .length +
                                                          widget
                                                              .nursesList
                                                              .length)],
                                                  fromSearch:
                                                  true,
                                                ))
                                                        : index < widget.pharmacyList.length + widget.clinicList.length+ widget.laboratoryList.length +widget.hospitalsList.length + widget.doctorList.length + widget.nursesList.length
                                                    ? GestureDetector(
                                                                onTap: () {
                                                                  Navigator.of(
                                                                          context)
                                                                      .push(
                                                                          MaterialPageRoute(
                                                                    builder:
                                                                        (context) {
                                                                      return LaboratoryInfoScr(
                                                                          laboratoryId:
                                                                              widget.laboratoryList[index - (widget.pharmacyList.length + widget.nursesList.length+widget.hospitalsList.length + widget.clinicList.length + widget.doctorList.length)].id);
                                                                    },
                                                                  ));
                                                                },
                                                                child: HealthcareTypedStartDetails(
                                                                    laboratory: widget.laboratoryList[index - (widget.hospitalsList.length + widget.nursesList.length+ widget.pharmacyList.length + widget.clinicList.length + widget.doctorList.length)],
                                                                    fromSearch: true,
                                                                    ))
                                                    : GestureDetector(
                                                                onTap: () {
                                                                  Navigator.of(
                                                                          context)
                                                                      .push(
                                                                          MaterialPageRoute(
                                                                    builder:
                                                                        (context) {
                                                                      return RadiologyInfoScr(
                                                                          radiologyId: widget
                                                                              .radiologyList[index - (widget.pharmacyList.length +widget.laboratoryList.length + widget.hospitalsList.length + widget.clinicList.length + widget.doctorList.length + widget.nursesList.length)]
                                                                              .id);
                                                                    },
                                                                  ));
                                                                },
                                                                child: HealthcareTypedStartDetails(
                                                                  radiology: widget.radiologyList[index -
                                                                      (widget
                                                                              .pharmacyList
                                                                              .length +widget
                                                                              .laboratoryList
                                                                              .length +widget
                                                                              .hospitalsList
                                                                              .length +
                                                                          widget
                                                                              .clinicList
                                                                              .length +
                                                                          widget
                                                                              .doctorList
                                                                              .length +
                                                                          widget
                                                                              .nursesList
                                                                              .length)],
                                                                  fromSearch:
                                                                      true,
                                                                ))
        )
                                :     widget.objectType == ObjectType.cars
                                    ? widget.carList.isEmpty
                                        ? Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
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
                                                    color: isLight
                                                        ? Colors.black
                                                        : Colors.white),
                                              ),
                                            ],
                                          )
                                        : ListView.separated(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 20, horizontal: 20),
                                            shrinkWrap: true,
                                            separatorBuilder:
                                                (context, index) => SizedBox(
                                              height: 15,
                                            ),
                                            itemCount: widget.carList.length,
                                            itemBuilder: (context, index) =>
                                                CarStartListingCard(
                                              width: 250,
                                              carModel: widget.carList[index],
                                            ),
                                          )
                                    : widget.objectType == ObjectType.salon
                                        ? widget.salonList.isEmpty
                                            ? Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    ImgAsset.IllustrationImage,
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    S.of(context).noItems,
                                                    style: TextStyle(
                                                        fontSize: 20,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: isLight
                                                            ? Colors.black
                                                            : Colors.white),
                                                  ),
                                                ],
                                              )
                                            : ListView.separated(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 5),
                                                shrinkWrap: true,
                                                separatorBuilder:
                                                    (context, index) =>
                                                        SizedBox(
                                                  height: 15,
                                                ),
                                                itemCount:
                                                    widget.salonList.length,
                                                itemBuilder: (context, index) =>
                                                    SalonWidgetCard(
                                                  salon:
                                                      widget.salonList[index],
                                                ),
                                              )
                                            : PublicSearchResults()
                : SearchWidgetLatestPop(
                    latest: widget.latest,
                    popular: widget.popular,
                    isLatestLoading: widget.isLatestLoading,
                    isPopularLoading: widget.isPopularLoading,
                    onSearch: (keyword) {
                      controller = TextEditingController(text: keyword);
                      this.keyword = keyword;
                      search(keyword, true);
                    }));
  }
}

class PublicSearchResults extends StatelessWidget {
  const PublicSearchResults({super.key});

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return BlocBuilder<SearchBloc, SearchState>(builder: (context, state) {
      print(state.searchResults.length);
      if (state.searchRequestState == RequestState.loaded) {
        return state.searchResults.isEmpty
            ? SingleChildScrollView(
                physics: NeverScrollableScrollPhysics(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.23),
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
                ),
              )
            : Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: GWidgetSafePagination(
                  isEnd: context
                          .read<SearchBloc>()
                          .state
                          .sentKeywordParameters
                          .isEnd ??
                      true,
                  isScroll: true,
                  isLoading: context
                          .read<SearchBloc>()
                          .state
                          .publicSearchRequestState ==
                      RequestState.loading,
                  onEnd: () {
                    context.read<SearchBloc>().add(GetSearchEvent(
                        sentKeywordParameters: SentKeywordParameters(
                            keyWord: state.sentKeywordParameters.keyWord,
                            isEnd: state.sentKeywordParameters.isEnd,
                            page: state.sentKeywordParameters.page,
                            type: state.sentKeywordParameters.type,
                            params: state.sentKeywordParameters.params)));
                  },
                  items: List.generate(
                    state.searchResults.length,
                    (index) {
                      final item = state.searchResults[index];

                      return Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 0),
                        child: item is PropModel
                            ? PropertyStartCard(prop: item)
                            : item is SalonModel
                                ? SalonStartWidgetCard(salon: item)
                                : item is CarModel
                                    ? CarStartListingCard(carModel: item)
                                    : item is GModelService
                                        ? HsStartListingCard(
                                            homeServiceModel: item)
                                        : item is PharmacyModel
                                            ? Container(
                                                width: 1000,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: 20,
                                                    vertical: 20),
                                                child: GestureDetector(
                                                    onTap: () {
                                                      Navigator.of(context)
                                                          .push(
                                                              MaterialPageRoute(
                                                        builder: (context) {
                                                          return PharmacyInfoScr(
                                                              id: item.id);
                                                        },
                                                      ));
                                                    },
                                                    child:
                                                        HealthcareStartDetails(
                                                      pharmacy: item,
                                                      fromSearch: true,
                                                    )))
                                            : item is ClinicModel
                                                ? Container(
                                                    width: 1000,
                                                    margin:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 20,
                                                            vertical: 20),
                                                    child: GestureDetector(
                                                        onTap: () {
                                                          Navigator.of(context)
                                                              .push(
                                                                  MaterialPageRoute(
                                                            builder: (context) {
                                                              return ClinicInfoScr(
                                                                id: item.id,
                                                                clinic: null,
                                                              );
                                                            },
                                                          ));
                                                        },
                                                        child:
                                                            HealthcareStartDetails(
                                                                clinic: item,
                                                                fromSearch:
                                                                    true)),
                                                  )
                                                : item is DoctorModel
                                                    ? Container(
                                                        width: 1000,
                                                        margin: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 20,
                                                                vertical: 20),
                                                        child: GestureDetector(
                                                            onTap: () {
                                                              Navigator.of(
                                                                      context)
                                                                  .push(
                                                                      MaterialPageRoute(
                                                                builder:
                                                                    (context) {
                                                                  return DoctorInfoScr(
                                                                    doctor:
                                                                        item,
                                                                  );
                                                                },
                                                              ));
                                                            },
                                                            child:
                                                                DoctorStartDetails(
                                                              fromSearch: true,
                                                              doctor: item,
                                                              onBook: () {
                                                                Navigator.of(
                                                                        context)
                                                                    .push(
                                                                        MaterialPageRoute(
                                                                  builder:
                                                                      (context) {
                                                                    return DoctorInfoScr(
                                                                      doctor:
                                                                          item,
                                                                    );
                                                                  },
                                                                ));
                                                              },
                                                            )))
                                                    : item is Hospital
                                                        ? Container(
                                                            width: 1000,
                                                            margin: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        20,
                                                                    vertical:
                                                                        20),
                                                            child:
                                                                GestureDetector(
                                                                    onTap: () {
                                                                      Navigator.of(
                                                                              context)
                                                                          .push(
                                                                              MaterialPageRoute(
                                                                        builder:
                                                                            (context) {
                                                                          return HospitalInfoScr(
                                                                            hospitalId:
                                                                                item.id,
                                                                          );
                                                                        },
                                                                      ));
                                                                    },
                                                                    child:
                                                                        HospitalStartDetails(
                                                                      hospital:
                                                                          item,
                                                                      fromSearch:
                                                                          true,
                                                                    )))
                            : item is RadiologyModel
                                                        ?Container(
                            width: 1000,
                            margin: EdgeInsets
                                .symmetric(
                                horizontal:
                                20,
                                vertical:
                                20),
                            child:
                            GestureDetector(
                                onTap: () {
                                  Navigator.of(
                                      context)
                                      .push(
                                      MaterialPageRoute(
                                        builder:
                                            (context) {
                                          return RadiologyInfoScr(
                                            radiologyId:
                                            item.id,
                                          );
                                        },
                                      ));
                                },
                                child:
                                HealthcareTypedStartDetails(
                                  radiology:
                                  item,
                                  fromSearch:
                                  true,
                                )))     :
                        item is LaboratoryModel
                                                        ? Container(
                                                            width: 1000,
                                                            margin: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        20,
                                                                    vertical:
                                                                        20),
                                                            child:
                                                                GestureDetector(
                                                                    onTap: () {
                                                                      Navigator.of(
                                                                              context)
                                                                          .push(
                                                                              MaterialPageRoute(
                                                                        builder:
                                                                            (context) {
                                                                          return LaboratoryInfoScr(
                                                                            laboratoryId:
                                                                                item.id,
                                                                          );
                                                                        },
                                                                      ));
                                                                    },
                                                                    child:
                                                                        HealthcareTypedStartDetails(
                                                                      laboratory:
                                                                          item,
                                                                      fromSearch:
                                                                          true,
                                                                    )))
                                                        : const SizedBox.shrink(),
                      );
                    },
                  ),
                ),
              );
      } else {
        return Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        );
      }
    });
  }
}

class PublicHealthcareSearchResults extends StatelessWidget {
  const PublicHealthcareSearchResults({super.key});

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return BlocBuilder<SearchBloc, SearchState>(builder: (context, state) {
      if (state.searchRequestState == RequestState.loaded) {
        return state.searchResults.isEmpty
            ? SingleChildScrollView(
                physics: NeverScrollableScrollPhysics(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.23),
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
                ),
              )
            : Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: GWidgetSafePagination(
                  isEnd: context
                          .read<SearchBloc>()
                          .state
                          .sentKeywordParameters
                          .isEnd ??
                      true,
                  isScroll: true,
                  isLoading: context
                          .read<SearchBloc>()
                          .state
                          .publicSearchRequestState ==
                      RequestState.loading,
                  onEnd: () {
                    context.read<SearchBloc>().add(GetSearchEvent(
                        sentKeywordParameters: SentKeywordParameters(
                            keyWord: state.sentKeywordParameters.keyWord,
                            isEnd: state.sentKeywordParameters.isEnd,
                            page: state.sentKeywordParameters.page,
                            params: state.sentKeywordParameters.params,
                            type: state.sentKeywordParameters.type)));
                  },
                  items: List.generate(
                    state.searchResults.length,
                    (index) {
                      final item = state.searchResults[index];

                      return Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 0),
                        child: item is RadiologyModel
                            ? Container(
                                width: 1000,
                                margin: EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 20),
                                child: GestureDetector(
                                    onTap: () {
                                      Navigator.of(context)
                                          .push(MaterialPageRoute(
                                        builder: (context) {
                                          return RadiologyInfoScr(
                                            radiologyId: item.id,
                                          );
                                        },
                                      ));
                                    },
                                    child: Container(
                                        child: HealthcareTypedStartDetails(
                                      radiology: item,
                                      fromSearch: true,
                                    ))),
                              )
                            : item is LaboratoryModel
                                ? Container(
                                    width: 1000,
                                    margin: EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 20),
                                    child: GestureDetector(
                                        onTap: () {
                                          Navigator.of(context)
                                              .push(MaterialPageRoute(
                                            builder: (context) {
                                              return LaboratoryInfoScr(
                                                laboratoryId: item.id,
                                              );
                                            },
                                          ));
                                        },
                                        child: HealthcareTypedStartDetails(
                                          laboratory: item,
                                          fromSearch: true,
                                        )),
                                  )
                                : item is PharmacyModel
                                    ? Container(
                                        width: 1000,
                                        margin: EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 20),
                                        child: GestureDetector(
                                            onTap: () {
                                              Navigator.of(context)
                                                  .push(MaterialPageRoute(
                                                builder: (context) {
                                                  return PharmacyInfoScr(
                                                      id: item.id);
                                                },
                                              ));
                                            },
                                            child: HealthcareStartDetails(
                                              pharmacy: item,
                                              fromSearch: true,
                                            )))
                                    : item is ClinicModel
                                        ? Container(
                                            width: 1000,
                                            margin: EdgeInsets.symmetric(
                                                horizontal: 20, vertical: 20),
                                            child: GestureDetector(
                                                onTap: () {
                                                  Navigator.of(context)
                                                      .push(MaterialPageRoute(
                                                    builder: (context) {
                                                      return ClinicInfoScr(
                                                        id: item.id,
                                                        clinic: null,
                                                      );
                                                    },
                                                  ));
                                                },
                                                child: HealthcareStartDetails(
                                                    clinic: item,
                                                    fromSearch: true)),
                                          )
                                        : item is DoctorModel
                                            ? Container(
                                                width: 1000,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: 20,
                                                    vertical: 20),
                                                child: GestureDetector(
                                                    onTap: () {
                                                      Navigator.of(context)
                                                          .push(
                                                              MaterialPageRoute(
                                                        builder: (context) {
                                                          return DoctorInfoScr(
                                                            doctor: item,
                                                          );
                                                        },
                                                      ));
                                                    },
                                                    child: DoctorStartDetails(
                                                      fromSearch: true,
                                                      doctor: item,
                                                      onBook: () {
                                                        Navigator.of(context)
                                                            .push(
                                                                MaterialPageRoute(
                                                          builder: (context) {
                                                            return DoctorInfoScr(
                                                              doctor: item,
                                                            );
                                                          },
                                                        ));
                                                      },
                                                    )))
                                            : item is Hospital
                                                ? Container(
                                                    width: 1000,
                                                    margin:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 20,
                                                            vertical: 20),
                                                    child: GestureDetector(
                                                        onTap: () {
                                                          Navigator.of(context)
                                                              .push(
                                                                  MaterialPageRoute(
                                                            builder: (context) {
                                                              return HospitalInfoScr(
                                                                hospitalId:
                                                                    item.id,
                                                              );
                                                            },
                                                          ));
                                                        },
                                                        child:
                                                            HospitalStartDetails(
                                                          hospital: item,
                                                          fromSearch: true,
                                                        )))
                                                : const SizedBox.shrink(),
                      );
                    },
                  ),
                ),
              );
      } else {
        return Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        );
      }
    });
  }
}

class GWidgetInfinteList extends StatefulWidget {
  const GWidgetInfinteList(
      {super.key,
      required this.onEnd,
      required this.isLoading,
      required this.items,
      required this.isEnd,
      this.isGrid = false,
      this.childAspectRatio = 0.8,
      this.isReverse = false,
      required this.isScroll});

  final Function() onEnd;
  final bool isLoading;
  final List<Widget> items;
  final bool isEnd;
  final bool isGrid;
  final double childAspectRatio;
  final bool isScroll;
  final bool isReverse;

  @override
  State<GWidgetInfinteList> createState() => _GWidgetInfinteListState();
}

class _GWidgetInfinteListState extends State<GWidgetInfinteList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!widget.isLoading && !widget.isEnd) {
          widget.onEnd();
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GWidgetLoading(
      isLoading: widget.isLoading && widget.items.isEmpty,
      body: widget.isGrid
          ? GridView.builder(
              shrinkWrap: true,
              physics: widget.isScroll ? null : NeverScrollableScrollPhysics(),
              reverse: widget.isReverse,
              controller: widget.isScroll ? _scrollController : null,
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: widget.childAspectRatio,
              ),
              itemCount: widget.items.length + 1,
              padding: const EdgeInsets.all(0),
              itemBuilder: (context, index) {
                if (index == widget.items.length) {
                  if (!widget.isEnd && widget.items.isNotEmpty) {
                    return Center(child: GWidgetLoadingCircle());
                  }
                  return SizedBox();
                }
                return widget.items[index];
              },
            )
          : (widget.isScroll
              ? ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics:
                      widget.isScroll ? null : NeverScrollableScrollPhysics(),
                  reverse: widget.isReverse,
                  controller: widget.isScroll ? _scrollController : null,
                  itemCount: widget.items.length + 1,
                  itemBuilder: (context, index) {
                    if (index == widget.items.length) {
                      if (!widget.isEnd && widget.items.isNotEmpty) {
                        return Center(
                            child: GWidgetLoadingCircle(
                          color: AppColors.primary,
                        ));
                      }
                      return SizedBox();
                    }
                    return widget.items[index];
                  })
              : LayoutBuilder(builder: (context, constraints) {
                  final children = <Widget>[];
                  children.addAll(widget.items);
                  if (!widget.isEnd && widget.items.isNotEmpty) {
                    children.add(Center(
                        child: GWidgetLoadingCircle(color: AppColors.primary)));
                  }

                  final col = Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: children,
                  );

                  if (constraints.maxHeight.isFinite) {
                    return ConstrainedBox(
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
                      child: col,
                    );
                  }

                  return SingleChildScrollView(
                    physics: NeverScrollableScrollPhysics(),
                    child: col,
                  );
                })),
    );
  }
}
