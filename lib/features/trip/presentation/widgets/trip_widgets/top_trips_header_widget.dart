import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../../configs/app_colors.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../controller/trip_bloc.dart';
import '../../controller/trip_event.dart';
import '../../controller/trip_state.dart';

class TopTripsHeaderWidget extends StatefulWidget {
  const TopTripsHeaderWidget(
      {super.key,
      required this.controller,
      required this.functionDate,
      required this.functionNumber,
      required this.numberController,
      required this.isBus});
  final TextEditingController controller;
  final TextEditingController numberController;
  final Function functionDate;
  final Function functionNumber;
  final bool isBus;

  @override
  State<TopTripsHeaderWidget> createState() => TopTripsHeaderWidgetState();
}

class TopTripsHeaderWidgetState extends State<TopTripsHeaderWidget> {
  void _showTravellersDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            S.of(context).travelers,
            style: TextStyle(
                color: AppColors.primary, fontWeight: FontWeight.bold),
          ),
          content: TextField(
            controller: widget.numberController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: S.of(context).selectNumberOfTravelers,
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.primary)),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(S.of(context).Cancel,
                  style: TextStyle(color: AppColors.textColor)),
            ),
            ElevatedButton(
              style:
                  ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              onPressed: () {
                widget.functionNumber();
                Navigator.of(context).pop();
              },
              child: Text(S.of(context).Save,
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final lastDay = DateTime(now.month == 12 ? now.year + 1 : now.year,
        now.month == 12 ? 1 : now.month + 1, now.day);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: today,
      lastDate: lastDay,
      builder: (context, child) {
        final isLight = ThemeControllerProvider.of(context).isLight;
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              // header background color
              onPrimary: Colors.white,
              // header text color
              onSurface: Colors.black,
              // body text color
              surface: Colors.white,
            ),
            dialogBackgroundColor: isLight ? Colors.white : Colors.black,
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final formatted = DateFormat('yyyy-MM-dd', 'en').format(picked);
      setState(() {
        widget.controller.text = formatted;
      });
      widget.functionDate();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripsBloc, TripsState>(builder: (context, state) {
      if (state is TripsLoaded) {
        return Positioned(
            top: 30,
            child: Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      context.read<TripsBloc>().add(GetCitiesRequested());
                    },
                    child: Icon(
                      Icons.arrow_back_outlined,
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      widget.isBus
                          ? GestureDetector(
                              onTap: _showTravellersDialog,
                              child: Image(
                                image: AssetImage(ImgAsset.peopleIcon),
                                color: Colors.white,
                                height: 25,
                                width: 25,
                              ),
                            )
                          : Container(),
                      widget.isBus ? SizedBox(width: 10) : Container(),
                      GestureDetector(
                        onTap: () {
                          _pickDate(context);
                        },
                        child: Image(
                          image: AssetImage(ImgAsset.calendarIcon),
                          color: Colors.white,
                          height: 25,
                          width: 25,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ));
      } else {
        return SizedBox();
      }
    });
  }
}
