import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';
import 'package:super_app/features/cars/data/models/car_model/car_color_model.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_uc.dart';
import 'package:super_app/features/cars/presentation/controller/cars_bloc.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_bottom_navi.dart';
import '../../screens/cars_filters_screen.dart';
import '../cars_widget_list.dart';
import 'cars_widget_makes.dart';
import 'cars_widget_top.dart';

class CarsBody extends StatefulWidget {
  const CarsBody(
      {super.key,
      required this.carsMakes,
      required this.carsMakesLoading,
      required this.cars,
      required this.carsLoading,
      required this.colors,
      this.initialKeyword});
  final List<CarMakeModel> carsMakes;
  final List<CarModel> cars;
  final List<CarColorModel> colors;
  final bool carsMakesLoading;
  final bool carsLoading;
  final String? initialKeyword;

  @override
  State<CarsBody> createState() => _CarsBodyState();
}

class _CarsBodyState extends State<CarsBody> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  CarsFiltersParameters carsFiltersParameters = CarsFiltersParameters();
  final TextEditingController search = TextEditingController();

  @override
  void initState() {
    context
        .read<CarsBloc>()
        .add(GetCarsCitiesEvent(noParameters: NoParameters()));
    context
        .read<CarsBloc>()
        .add(GetCarsMakesEvent(noParameters: NoParameters()));
    // If an initial keyword is provided, prefill and search
    if (widget.initialKeyword != null && widget.initialKeyword!.isNotEmpty) {
      search.text = widget.initialKeyword!;
    }
    getCars();
    super.initState();
  }

  void getCars() {
    context.read<CarsBloc>().add(GetCarsEvent(
        getCarsParameters: GetCarsParameters(
            clearData: true,
            color: carsFiltersParameters.color,
            cityID: carsFiltersParameters.cityID,
            minPrice: carsFiltersParameters.priceRange?.start.toString(),
            maxPrice: carsFiltersParameters.priceRange?.end.toString(),
            mileage: carsFiltersParameters.mileage,
            carCondition: carsFiltersParameters.condition,
            bodyType: carsFiltersParameters.bodyType,
            fuelType: carsFiltersParameters.fuelType,
            transmission: carsFiltersParameters.transmission,
            keyword: search.text.isEmpty ? null : search.text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: Drawer(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
        child: CarsFiltersScreen(
          colors: AppColors.carsColors,
          carsFiltersParameters: carsFiltersParameters,
          onSave: (parameters) {
            setState(() {
              carsFiltersParameters = parameters;
            });
            getCars();
          },
        ),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        top: false,
        left: false,
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CarsWidgetTop(
              search: search,
              onSearch: () {
                getCars();
              },
              onOpenDrawer: () {
                _scaffoldKey.currentState?.openEndDrawer();
              },
            ),
            CarsWidgetMakes(
              isLoading: widget.carsMakesLoading,
              brands: widget.carsMakes,
            ),
            // SizedBox(height: 10),
            Expanded(
                child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: SafeArea(
                        top: false,
                        child: CarsWidgetList(
                          cars: widget.cars,
                          isLoading: widget.carsLoading,
                        )))),
            GWidgetBottomNavi()
          ],
        ),
      ),
    );
  }
}
