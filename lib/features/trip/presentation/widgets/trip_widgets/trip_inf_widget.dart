import 'package:flutter/material.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import 'package:super_app/features/trip/presentation/widgets/trip_widgets/top_trip_inf_widget.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/usecases/get_trips_search_uc.dart';
import 'bottom_trip_inf_widget.dart';
import 'center_trip_inf_widget.dart';
import 'dotted_divider.dart';

class TripInfWidget extends StatelessWidget {
  const TripInfWidget(
      {super.key,
      required this.function,
      required this.image,
      required this.companyName,
      required this.companyId,
      required this.carType,
      required this.startDate,
      required this.endDate,
      required this.availableSeats,
      required this.price,
      this.isBus = true,
      required this.isComplete,
      required this.parameters,
      this.saved = false, required this.trip});

  final String companyName;
  final GetTripsParameters parameters;
  final int companyId;
  final String carType;
  final Function function;
  final String image;
  final String startDate;
  final String endDate;
  final int availableSeats;
  final String price;
  final bool isBus;
  final bool isComplete;
  final bool saved;
  final TripModel trip;

  @override
  Widget build(BuildContext context) {

    final isLight = ThemeControllerProvider.of(context).isLight;
    return GestureDetector(
      onTap: () {
        function();
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5),
        height: 176,
        decoration: BoxDecoration(
            color:isLight? Colors.white:Color(0xff999999).withOpacity( 0.05), borderRadius: BorderRadius.circular(10)),
        child: Column(
          children: [
            TopTripInfWidget(
              image: image,
              companyName: companyName,
              carType: carType,
              statusText: !saved
                  ? isComplete
                      ? S.of(context).completed
                      : S.of(context).available
                  : isComplete
                      ? S.of(context).Unpaid
                      : S.of(context).Paid,
              statusColor:
                  isComplete ? AppColors.redColor : AppColors.greenColor,
              companyId: companyId,
              parameters: parameters,
            ),
            CenterTripInfWidget(
                startDate: startDate, endDate: endDate,trip:trip, isBus: isBus),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: DottedDivider(
                color: AppColors.textColor,
              ),
            ),
            BottomTripInfWidget(
              availableSeats: isBus ? availableSeats : null,
              price: price,
            )
          ],
        ),
      ),
    );
  }
}
