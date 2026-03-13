import 'package:flutter/material.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/general_widgets/g_widget_txt_field.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../core/general_widgets/g_widget_divider.dart';
import '../../../../generated/l10n.dart';
import '../../../filters/presentation/widgets/filt_widget_options.dart';
import '../../../filters/presentation/widgets/filt_widget_rate.dart';
import '../../data/models/car_model/car_color_model.dart';

List<CarFilterText> bodyTypes = [
  CarFilterText(
      text: S.of(App.scaffoldMessengerKey.currentContext!).sedan,
      value: 'Sedan'),
  CarFilterText(
      text: S.of(App.scaffoldMessengerKey.currentContext!).truck,
      value: 'Truck')
];
List<CarFilterText> fuelTypes = [
  CarFilterText(
      text: S.of(App.scaffoldMessengerKey.currentContext!).gasoline,
      value: 'Gasoline'),
  CarFilterText(
      text: S.of(App.scaffoldMessengerKey.currentContext!).hybrid,
      value: 'Hybrid')
];
List<CarFilterText> transmissions = [
  CarFilterText(
      text: S.of(App.scaffoldMessengerKey.currentContext!).automatic,
      value: 'Automatic'),
  CarFilterText(
      text: S.of(App.scaffoldMessengerKey.currentContext!).manual,
      value: 'Manual')
];

List<CarFilterText> conditions = [
  CarFilterText(text: S.of(App.scaffoldMessengerKey.currentContext!).newCar, value: 'new'),
  CarFilterText(text: S.of(App.scaffoldMessengerKey.currentContext!).usedCar, value: 'used')
];

class CarFilterText {
  final String text;
  final String value;

  CarFilterText({required this.text, required this.value});
}

class CarsFiltersScreen extends StatefulWidget {
  const CarsFiltersScreen(
      {super.key,
      required this.onSave,
      required this.carsFiltersParameters,
      required this.colors});

  final Function(CarsFiltersParameters parameters) onSave;
  final CarsFiltersParameters carsFiltersParameters;
  final List<CarColorModel> colors;

  @override
  State<CarsFiltersScreen> createState() => _CarsFiltersScreenState();
}

class _CarsFiltersScreenState extends State<CarsFiltersScreen> {
  TextEditingController mileage = TextEditingController();
  RangeValues priceRange = App.carsPriceRange;
  String? mileageText;
  int? bodyType;
  int? fuelType;
  int? transmission;
  int? conditionIndex;
  int? color;
  int? cityIndex;

  @override
  void initState() {
    mileage = TextEditingController(text: widget.carsFiltersParameters.mileage);
    if (widget.carsFiltersParameters.bodyType != null) {
      bodyType = bodyTypes.indexWhere(
          (element) => element.value == widget.carsFiltersParameters.bodyType!);
    }
    if (widget.carsFiltersParameters.priceRange != null) {
      priceRange = RangeValues(widget.carsFiltersParameters.priceRange!.start,
          widget.carsFiltersParameters.priceRange!.end);
    }
    if (widget.carsFiltersParameters.fuelType != null) {
      fuelType = fuelTypes.indexWhere(
          (element) => element.value == widget.carsFiltersParameters.fuelType!);
    }
    if (widget.carsFiltersParameters.transmission != null) {
      transmission = transmissions.indexWhere((element) =>
          element.value == widget.carsFiltersParameters.transmission!);
    }
    if (widget.carsFiltersParameters.condition != null) {
      conditionIndex = conditions.indexWhere((element) =>
          element.value == widget.carsFiltersParameters.condition!);
    }
    if (widget.carsFiltersParameters.color != null) {
      color = widget.colors.indexOf(widget.carsFiltersParameters.color!);
    }
    if (widget.carsFiltersParameters.cityID != null) {
      cityIndex = App.cities
          .map((e) => e.id)
          .toList()
          .indexOf(widget.carsFiltersParameters.cityID);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 40),
            Padding(
              padding: EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.arrow_back,
                          color: isLight ? Colors.black : Colors.white,
                          size: 22)),
                  Text(S.of(context).SearchFilters,
                      style: AppFontStyle(
                              fontSize: 15, fontWeight: FontWeight.w400)
                          .getFontStyle()),
                  SizedBox()
                ],
              ),
            ),
            Padding(
                padding: EdgeInsets.all(20),
                child: Row(
                  children: [
                    Expanded(
                      child: GWidgetTxtField(
                        hintTxt: S.of(context).mileage,
                        controller: mileage,
                        isDicimal: true,
                        height: 40,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text('Km', style: AppFontStyle().getFontStyle())
                  ],
                )),
            FiltWidgetRate(
              title: S.of(context).PriceRange,
              min: App.carsPriceRange.start,
              max: App.carsPriceRange.end,
              range: priceRange,
              showText: '\$text',
              onRangeChanged: (range) {
                setState(() {
                  priceRange = range;
                });
              },
            ),
            FiltWidgetOptions(
              title: S.of(context).cities,
              pickedIndex: cityIndex,
              texts: App.cities.map((e) => e.name ?? '').toList(),
              onPress: (index) {
                setState(() {
                  cityIndex = index;
                });
              },
            ),
            FiltWidgetOptions(
              title: S.of(context).colors,
              pickedIndex: color,
              texts: widget.colors.map((e) => e.name.toString()).toList(),
              onPress: (index) {
                setState(() {
                  color = index;
                });
              },
            ),
            FiltWidgetOptions(
              title: S.of(context).body_types,
              pickedIndex: bodyType,
              texts: bodyTypes.map((e) => e.text).toList(),
              onPress: (index) {
                setState(() {
                  bodyType = index;
                });
              },
            ),
            FiltWidgetOptions(
              title: S.of(context).fuel_types,
              pickedIndex: fuelType,
              texts: fuelTypes.map((e) => e.text).toList(),
              onPress: (index) {
                setState(() {
                  fuelType = index;
                });
              },
            ),
            FiltWidgetOptions(
              title: S.of(context).transmission,
              pickedIndex: transmission,
              texts: transmissions.map((e) => e.text).toList(),
              onPress: (index) {
                setState(() {
                  transmission = index;
                });
              },
            ),
            FiltWidgetOptions(
              title: S.of(App.scaffoldMessengerKey.currentContext!).carCondition,
              pickedIndex: conditionIndex,
              texts: conditions.map((e) => e.text).toList(),
              onPress: (index) {
                setState(() {
                  conditionIndex = index;
                });
              },
            ),
            GWidgetDivider(),
            Padding(
              padding: EdgeInsets.only(bottom: 25, top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GWidgetButton(
                    backgroundColor: AppColors.primary,
                    text: S.of(context).Apply,
                    padding: 0,
                    width: 90,
                    raduis: 40,
                    colorText: Colors.white,
                    onPressed: () {
                      widget.onSave(CarsFiltersParameters(
                        priceRange: priceRange,
                        cityID: cityIndex == null
                            ? null
                            : App.cities[cityIndex!].id,
                        color: color == null ? null : widget.colors[color!],
                        mileage: mileage.text.isEmpty ? null : mileage.text,
                        bodyType: bodyType == null
                            ? null
                            : bodyTypes[bodyType!].value,
                        fuelType: fuelType == null
                            ? null
                            : fuelTypes[fuelType!].value,
                        condition: conditionIndex==null?null:conditions[conditionIndex!].value,
                        transmission: transmission == null
                            ? null
                            : transmissions[transmission!].value,
                      ));
                      Navigator.pop(context);
                    },
                  ),
                  SizedBox(width: 15),
                  GWidgetButton(
                    backgroundColor: Colors.transparent,
                    border: Border.all(color: AppColors.primary),
                    text: S.of(context).ResetFilter,
                    padding: 0,
                    width: 150,
                    raduis: 40,
                    colorText: AppColors.primary,
                    onPressed: () {
                      widget.onSave(CarsFiltersParameters());
                      Navigator.pop(context);
                    },
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class CarsFiltersParameters {
  final String? mileage;
  final RangeValues? priceRange;
  final String? bodyType;
  final String? fuelType;
  final String? transmission;
  final CarColorModel? color;
  final int? cityID;
  final String? condition;

  CarsFiltersParameters(
      {this.mileage,
      this.priceRange,
      this.bodyType,
      this.fuelType,
      this.color,
      this.transmission,
      this.cityID,
      this.condition});
}
