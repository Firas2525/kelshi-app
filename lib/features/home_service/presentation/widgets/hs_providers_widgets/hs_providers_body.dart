import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app.dart';
import '../../../../../core/general_models/home_service_model/g_model_service.dart';
import '../../../data/models/service_category_model.dart';
import '../../../domain/usecases/get_services_uc.dart';
import '../../controller/home_serv_bloc.dart';
import '../../screens/hs_filters_scr.dart';
import 'hs_provider_widget_card.dart';
import 'hs_providers_widget_header.dart';

class HsProvidersBody extends StatefulWidget {
  const HsProvidersBody(
      {super.key,
      required this.serviceCategoryModel,
      required this.loading,
      required this.servicesEnd,
      required this.services});
  final ServiceCategoryModel serviceCategoryModel;
  final bool loading;
  final bool servicesEnd;
  final List<GModelService> services;

  @override
  State<HsProvidersBody> createState() => _HsProvidersBodyState();
}

class _HsProvidersBodyState extends State<HsProvidersBody> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  HsFiltersParameters filtersParameters = HsFiltersParameters();
  String search = '';
  // When true, child header should block showing any suggestions until user types again
  bool _blockSuggestions = false;

  getServices({int? page}) {
    context.read<HomeServBloc>().add(GetHomeServicesEvent(
        getHomeServicesParameters: GetHomeServicesParameters(
            page: page ?? context.read<HomeServBloc>().state.servicesPage,
            date: filtersParameters.datePicked,
            keyword: search.isNotEmpty ? search : null,
            cityID: filtersParameters.cityIndex == null
                ? null
                : App.cities[filtersParameters.cityIndex!].id,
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
            typeID: widget.serviceCategoryModel.id)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      key: _scaffoldKey,
      endDrawer: Drawer(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
        child: HsFiltersScr(
            parameters: filtersParameters,
            categories: [],
            hideTypes: true,
            onSubmitFilters: (parameters) {
              setState(() {
                filtersParameters = parameters;
              });
              getServices(page: 1);
            }),
      ),
      body: SafeArea(
          child: Column(
        children: [
          HsProvidersWidgetHeader(
              serviceCategoryModel: widget.serviceCategoryModel,
              blockSuggestions: _blockSuggestions,
              onTyping: (value) {
                // user typed again -> allow suggestions and update local search
                setState(() {
                  _blockSuggestions = false;
                  search = value;
                });
              },
              onSubmitChanged: (value) {
                setState(() {
                  search = value;
                  // block suggestions until user types again
                  _blockSuggestions = true;
                });
                getServices(page: 1);

              },
              onOpenDrawer: () {
                // ensure suggestions are blocked and overlays removed before opening drawer
                setState(() { _blockSuggestions = true; });
                _scaffoldKey.currentState?.openEndDrawer();
              }),
          HsWidgetServicesList(
              loading: widget.loading,
              onEnd: () {
                getServices();
              },
              isEnd: widget.servicesEnd,
              services: widget.services,
              padding: EdgeInsets.all(20))
        ],
      )),
    );
  }
}
