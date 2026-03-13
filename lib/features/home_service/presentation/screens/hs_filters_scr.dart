import 'package:flutter/material.dart';
import 'package:super_app/app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_button.dart';
import '../../../../core/general_widgets/g_widget_dates.dart';
import '../../../../generated/l10n.dart';
import '../../../filters/presentation/widgets/filt_widget_gover.dart';
import '../../../filters/presentation/widgets/filt_widget_options.dart';
import '../../../filters/presentation/widgets/filt_widget_rate.dart';
import '../../data/models/service_category_model.dart';

class HsFiltersScr extends StatefulWidget {
  const HsFiltersScr(
      {super.key,
      required this.parameters,
      required this.categories,
      required this.onSubmitFilters,
      this.hideTypes = false});
  final HsFiltersParameters parameters;
  final List<ServiceCategoryModel> categories;
  final Function(HsFiltersParameters parameters) onSubmitFilters;
  final bool hideTypes;

  @override
  State<HsFiltersScr> createState() => _HsFiltersScrState();
}

class _HsFiltersScrState extends State<HsFiltersScr> {
  HsFiltersParameters parameters = HsFiltersParameters();

  @override
  void initState() {
    parameters = widget.parameters;
    super.initState();
  }

  DateTime _addMonths(DateTime date, int monthsToAdd) {
    int year = date.year;
    int month = date.month + monthsToAdd;

    // Handle overflow of months > 12
    year += (month - 1) ~/ 12;
    month = ((month - 1) % 12) + 1;

    // Clamp day to last day of target month
    int day = date.day;
    int lastDayOfTargetMonth = DateTime(year, month + 1, 0).day;
    if (day > lastDayOfTargetMonth) {
      day = lastDayOfTargetMonth;
    }

    return DateTime(
      year,
      month,
      day,
      date.hour,
      date.minute,
      date.second,
      date.millisecond,
      date.microsecond,
    );
  }

  List<DateTime> _datesForNextTwoMonths() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day); // strip time
    final end = _addMonths(start, 2);

    final dates = <DateTime>[];
    var current = start;

    while (!current.isAfter(end)) {
      dates.add(current);
      current = current.add(const Duration(days: 1));
    }

    return dates;
  }

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
            FiltWidgetGover(
                pickedIndex: parameters.cityIndex,
                onPicked: (index) {
                  setState(() {
                    parameters = parameters.copyWith(cityIndex: index);
                  });
                }),
            if (!widget.hideTypes)
              Column(
                children: [
                  FiltWidgetOptions(
                      title: S.of(context).choose_categoires,
                      pickedIndex: parameters.categoryIndex,
                      texts: widget.categories
                          .map((e) => e.name ?? S.of(context).Services)
                          .toList(),
                      onPress: (index) {
                        setState(() {
                          parameters =
                              parameters.copyWith(categoryIndex: index);
                        });
                      }),
                  SizedBox(height: 20),
                ],
              ),
            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: 15),
            //   child: GWidgetDates(
            //       showStatus: false,
            //       dateTimePicked: parameters.datePicked,
            //       onPick: (dateTimePicked) {
            //         setState(() {
            //           parameters =
            //               parameters.copyWith(datePicked: dateTimePicked);
            //         });
            //       },
            //       dates: _datesForNextTwoMonths()),
            // ),
            // Padding(
            //   padding: EdgeInsets.all(15),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Text(S.of(context).rating,
            //           style: AppFontStyle(
            //                   fontSize: 16.8, fontWeight: FontWeight.w400)
            //               .getFontStyle()),
            //       SizedBox(height: 15),
            //       Row(
            //         children: List.generate(
            //           5,
            //           (index) => Padding(
            //             padding: EdgeInsets.only(left: 5),
            //             child: GestureDetector(
            //               onTap: () {
            //                 setState(() {
            //                   parameters =
            //                       parameters.copyWith(rateIndex: index);
            //                 });
            //               },
            //               child: CircleAvatar(
            //                 radius: 19,
            //                 backgroundColor: Colors.grey.withValues(alpha: 0.2),
            //                 child: index <= (parameters.rateIndex ?? -1)
            //                     ? Icon(Icons.star,
            //                         color: AppColors.rateColor, size: 24)
            //                     : Icon(Icons.star_outline,
            //                         color: Colors.grey, size: 24),
            //               ),
            //             ),
            //           ),
            //         ),
            //       )
            //     ],
            //   ),
            // ),
            // SizedBox(height: 15),
            FiltWidgetRate(
              title: S.of(context).PriceRange,
              min: App.homeServicesPriceRange.start,
              max: App.homeServicesPriceRange.end,
              range: parameters.rangeValues ?? App.homeServicesPriceRange,
              showText: '\$text',
              onRangeChanged: (range) {
                setState(() {
                  parameters = parameters.copyWith(rangeValues: range);
                });
              },
            ),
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
                      widget.onSubmitFilters(parameters);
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
                      setState(() {
                        parameters = HsFiltersParameters();
                      });
                      widget.onSubmitFilters(HsFiltersParameters());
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

class HsFiltersParameters {
  final int? cityIndex;
  final int? categoryIndex;
  final int? rateIndex;
  final DateTime? datePicked;
  final RangeValues? rangeValues;
  HsFiltersParameters(
      {this.cityIndex,
      this.categoryIndex,
      this.rateIndex,
      this.datePicked,
      this.rangeValues});

  HsFiltersParameters copyWith(
      {int? cityIndex,
      int? categoryIndex,
      int? rateIndex,
      DateTime? datePicked,
      RangeValues? rangeValues}) {
    return HsFiltersParameters(
        cityIndex: cityIndex ?? this.cityIndex,
        categoryIndex: categoryIndex ?? this.categoryIndex,
        rateIndex: rateIndex ?? this.rateIndex,
        datePicked: datePicked ?? this.datePicked,
        rangeValues: rangeValues ?? this.rangeValues);
  }
}
