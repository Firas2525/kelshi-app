import 'package:flutter/material.dart';
import '../../../../../core/general_widgets/g_widget_bottom_navi.dart';
import '../../../../../core/general_widgets/g_widget_header_image.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../../home_service/data/models/service_category_model.dart';
import '../../../../home_service/presentation/widgets/hs_categories_widgets/hs_categories_widget_grid.dart';

class EntainCategoriesBody extends StatefulWidget {
  const EntainCategoriesBody(
      {super.key, required this.categoriesLoading, required this.categories});
  final bool categoriesLoading;
  final List<ServiceCategoryModel> categories;

  @override
  State<EntainCategoriesBody> createState() => _EntainCategoriesBodyState();
}

class _EntainCategoriesBodyState extends State<EntainCategoriesBody> {
  TextEditingController search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // key: _scaffoldKey,
      // endDrawer: Drawer(
      //   backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      //   surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
      //   child: HsFiltersScr(
      //       parameters: filtersParameters,
      //       categories: widget.categories,
      //       onSubmitFilters: (parameters) {
      //         setState(() {
      //           filtersParameters = parameters;
      //         });
      //         getServices(page: 1);
      //       }),
      // ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        top: false,
        left: false,
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GWidgetHeaderImage(
              imgAsset: ImgAsset.entainBackground,
              innerText: S.of(context).find_ways_to_have_fun_that_you_enjoy,
              text: S.of(context).entertainment,
              enableSuggestions: false,
              suggestionType: 'entertainment',
              onSearchSubmit: (value) {
                setState(() {
                  search.text = value;
                });
                // getServices(page: 1);
              },
              onOpenDrawer: () {
                // _scaffoldKey.currentState?.openEndDrawer();
              },
              search: search,
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(15),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      HsCategoriesWidgetGrid(
                          onNavi: (category) {},
                          categories: widget.categories,
                          loading: widget.categoriesLoading),
                      SizedBox(height: 35),
                      // HsCategoriesWidgetSuggest(
                      //     services: widget.suggestedtServices,
                      //     loading: widget.suggestedtServicesLoading),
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
