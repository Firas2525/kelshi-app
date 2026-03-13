import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/home_service/domain/usecases/get_services_uc.dart';
import 'package:super_app/features/home_service/presentation/controller/home_serv_bloc.dart';
import 'package:super_app/features/save/presentation/controller/save_bloc.dart';
import '../../../../../core/general_widgets/g_widget_bottom_navi.dart';
import '../../../../../core/general_widgets/g_widget_header_image.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../data/models/service_category_model.dart';
import '../../screens/hs_filters_scr.dart';
import '../../screens/hs_providers_scr.dart';
import '../hs_providers_widgets/hs_provider_widget_card.dart';
import 'hs_categories_widget_grid.dart';
import 'hs_categories_widget_suggest.dart';

class HsCategoriesBody extends StatefulWidget {
  const HsCategoriesBody(
      {super.key,
      required this.categories,
      required this.servicesCategoriesLoading,
      required this.suggestedtServices,
      required this.suggestedtServicesLoading,
      required this.services,
      required this.servicesLoading,
      required this.servicesEnd,
      this.initialKeyword});
  final List<ServiceCategoryModel> categories;
  final bool servicesCategoriesLoading;
  final List<GModelService> suggestedtServices;
  final bool suggestedtServicesLoading;
  final List<GModelService> services;
  final bool servicesLoading;
  final bool servicesEnd;
  final String? initialKeyword;

  @override
  State<HsCategoriesBody> createState() => _HsCategoriesBodyState();
}

class _HsCategoriesBodyState extends State<HsCategoriesBody> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  HsFiltersParameters filtersParameters = HsFiltersParameters();

  TextEditingController search = TextEditingController();

  @override
  void initState() {
    if (App.userModel.token != null) {
      context
          .read<SaveBloc>()
          .add(GetSaveHsEvent(noParameters: NoParameters()));
    }
    filtersParameters = HsFiltersParameters();
    if (widget.initialKeyword != null && widget.initialKeyword!.isNotEmpty) {
      search.text = widget.initialKeyword!;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getServices(page: 1);
      });
    }
    super.initState();
  }

  getServices({int? page}) {
    context.read<HomeServBloc>().add(GetHomeServicesEvent(
        getHomeServicesParameters: GetHomeServicesParameters(
            page: page ?? context.read<HomeServBloc>().state.servicesPage,
            date: filtersParameters.datePicked,
            cityID: filtersParameters.cityIndex == null
                ? null
                : App.cities[filtersParameters.cityIndex!].id,
            keyword: search.text.isEmpty ? null : search.text,
            maxPrice: filtersParameters.rangeValues?.end ==
                    App.homeServicesPriceRange.end
                ? null
                : (filtersParameters.rangeValues?.end == null
                    ? null
                    : filtersParameters.rangeValues!.end.toString()),
            minPrice: filtersParameters.rangeValues?.start ==
                    App.homeServicesPriceRange.start
                ? null
                : (filtersParameters.rangeValues?.start == null
                    ? null
                    : filtersParameters.rangeValues!.start.toString()),
            rating: filtersParameters.rateIndex == null
                ? null
                : filtersParameters.rateIndex! + 1,
            typeID: filtersParameters.categoryIndex == null
                ? null
                : widget.categories[filtersParameters.categoryIndex!].id)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: Drawer(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
        child: HsFiltersScr(
            parameters: filtersParameters,
            categories: widget.categories,
            onSubmitFilters: (parameters) {
              setState(() {
                filtersParameters = parameters;
              });
              getServices(page: 1);
            }),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        top: false,
        left: false,
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GWidgetHeaderImage(
              imgAsset: ImgAsset.homeServicesBackground,
              innerText: S.of(context).find_the_home_services_you_looking,
              text: S.of(context).home_services,
              enableSuggestions: true,
              suggestionType: 'home_services',
              onSearchSubmit: (value) {
                setState(() {
                  search.text = value;
                });
                getServices(page: 1);
              },
              onOpenDrawer: () {
                _scaffoldKey.currentState?.openEndDrawer();
              },
              search: search,
            ),
            filtersParameters.categoryIndex != null ||
                    filtersParameters.rateIndex != null ||
                    filtersParameters.datePicked != null ||
                    filtersParameters.rangeValues?.start != null ||
                    filtersParameters.rangeValues?.end != null ||
                    filtersParameters.cityIndex != null ||
                    search.text.isNotEmpty
                ? HsWidgetServicesList(
                    services: widget.services,
                    loading: widget.servicesLoading,
                    padding: EdgeInsets.all(15),
                    onEnd: () {
                      getServices();
                    },
                    isEnd: widget.servicesEnd,
                  )
                : Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(15),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 20),
                            HsCategoriesWidgetGrid(
                                onNavi: (category) async {
                                  await Navigator.pushNamed(
                                      context, HsProvidersScr.route,
                                      arguments: HsProvidersArgu(
                                              serviceCategoryModel: category)
                                          .toArgu());
                                },
                                categories: widget.categories,
                                loading: widget.servicesCategoriesLoading),
                            SizedBox(height: 35),
                            HsCategoriesWidgetSuggest(
                                services: widget.suggestedtServices,
                                loading: widget.suggestedtServicesLoading),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
            GWidgetBottomNavi()
          ],
        ),
      ),
    );
  }
}
