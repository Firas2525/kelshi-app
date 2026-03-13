import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/trip/data/models/trip_model.dart';
import 'package:super_app/features/trip/presentation/widgets/bus_widgets/seats_row_widget.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_button.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../controller/trip_bloc.dart';
import '../../controller/trip_state.dart';
import 'seat_widget.dart';

class SeatsDetails extends StatefulWidget {
  const SeatsDetails({
    super.key,
    required this.reservedSeats,
    required this.trip,
  });

  final List<dynamic> reservedSeats;
  final TripModel trip;

  @override
  State<SeatsDetails> createState() => _SeatsDetailsState();
}

class _SeatsDetailsState extends State<SeatsDetails> {
  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;

    // اجمالي عدد المقاعد (متغير)
    final int totalSeats =
        widget.trip.availableSeats; // ← اجعلها تأتي من TripModel
    final int seatsPerRow = 4;
    final int rows = (totalSeats / seatsPerRow).ceil();

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 45.0),
        child: BlocBuilder<TripsBloc, TripsState>(
          builder: (context, state) {
            if (state is BusReadyToBook) {
              return ListView.builder(
                itemCount: rows + 1,
                itemBuilder: (context, index) {
                  // الزر في النهاية
                  if (index == rows) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 20.0),
                      child: GWidgetButton(
                        backgroundColor: AppColors.primary,
                        onPressed: () => Navigator.of(context).pop(),
                        text: S.of(context).Save,
                      ),
                    );
                  }

                  int start = index * seatsPerRow;

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Column(
                      children: [
                        index == 0
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Image(
                                    image: AssetImage(ImgAsset.driveImage),
                                    color:
                                        isLight ? Colors.black : Colors.white,
                                    height: 70,
                                    width: 70,
                                  ),
                                  SizedBox(width: 100),
                                ],
                              )
                            : SizedBox(),

                        index == 0 ? SizedBox(height: 10) : SizedBox(),

                        // صف المقاعد
                        SeatsRowWidget(
                          state: state,
                          reservedSeats: widget.reservedSeats,
                          start: start,
                          allSeats: widget.trip.availableSeats,
                        )
                      ],
                    ),
                  );
                },
              );
            } else {
              return SizedBox();
            }
          },
        ),
      ),
    );
  }
}
