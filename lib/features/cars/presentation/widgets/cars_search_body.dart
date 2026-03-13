import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/features/cars/data/models/car_model/car_color_model.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/cars/presentation/controller/cars_bloc.dart';

import '../../data/models/car_make_model.dart';
import '../../domain/usecases/get_cars_uc.dart';
import '../screens/cars_filters_screen.dart';
import 'cars_search_widgets/cars_search_widget_top.dart';
import 'cars_search_widgets/cars_search_widget_years.dart';
import 'cars_widget_list.dart';

class CarsSearchBody extends StatefulWidget {
  const CarsSearchBody(
      {super.key,
      required this.carMakeModel,
      required this.modelsLoading,
      required this.models,
      required this.cars,
      required this.carsLoading,
      required this.colors});
  final CarMakeModel carMakeModel;
  final bool modelsLoading;
  final List<CarMakeModel> models;
  final List<CarModel> cars;
  final List<CarColorModel> colors;
  final bool carsLoading;

  @override
  State<CarsSearchBody> createState() => _CarsSearchBodyState();
}

class _CarsSearchBodyState extends State<CarsSearchBody> {
  int? modelIndex;
  int? yearIndex;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  CarsFiltersParameters carsFiltersParameters = CarsFiltersParameters();

  final TextEditingController search = TextEditingController();

  void getCars({bool clearData = false}) {
    context.read<CarsBloc>().add(GetCarsEvent(
        getCarsParameters: GetCarsParameters(
            keyword: search.text.isEmpty ? null : search.text,
            makeID: widget.carMakeModel.id?.toString(),
            modelID: modelIndex == null
                ? null
                : widget.models[modelIndex!].id?.toString(),
            color: carsFiltersParameters.color,
            year: yearIndex == null
                ? null
                : widget.models[modelIndex!].years?[yearIndex!].year.toString(),
            bodyType: carsFiltersParameters.bodyType,
            carCondition: carsFiltersParameters.condition,
            fuelType: carsFiltersParameters.fuelType,
            transmission: carsFiltersParameters.transmission,
            cityID: carsFiltersParameters.cityID,
            clearData: true,
            minPrice: carsFiltersParameters.priceRange?.start.toString(),
            maxPrice: carsFiltersParameters.priceRange?.end.toString(),
            mileage: carsFiltersParameters.mileage)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
            getCars(clearData: true);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 12, right: 12, top: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CarsSearchWidgetTop(
              title: widget.carMakeModel.name ?? '',
              image: widget.carMakeModel.image,
              search: search,
              models: widget.models,
              modelsLoading: widget.modelsLoading,
              onModelChanged: (index) {
                if (modelIndex == index) {
                  modelIndex = null;
                } else {
                  modelIndex = index;
                }
                yearIndex = null;
                setState(() {});
                getCars();
              },
              onSubmittedSeach: (value) {
                getCars();
              },
              onOpenDrawer: () {
                _scaffoldKey.currentState?.openEndDrawer();
              },
              modelIndex: modelIndex,
            ),
            SizedBox(height: 20),
            if (modelIndex != null)
              CarsSearchWidgetYears(
                yearIndex: yearIndex,
                years: widget.models[modelIndex!].years ?? [],
                onYearChanged: (index) {
                  if (yearIndex == index) {
                    yearIndex = null;
                  } else {
                    yearIndex = index;
                  }
                  setState(() {});
                  getCars();
                },
              ),
            Expanded(
                child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 0),
                    child: SafeArea(
                        child: CarsWidgetList(
                      cars: widget.cars,
                      isLoading: widget.carsLoading,
                    ))))
          ],
        ),
      ),
    );
  }
}
