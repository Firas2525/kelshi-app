import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import '../../../../../generated/l10n.dart';
import '../controller/trip_bloc.dart';
import '../controller/trip_state.dart';
import '../widgets/bus_widgets/bus_travelers_inf_listview.dart';

class BusTravelersInfScr extends StatefulWidget {
  const BusTravelersInfScr({super.key, required this.number});

  final int number;

  @override
  State<BusTravelersInfScr> createState() => _BusTravelersInfScrState();
}

class _BusTravelersInfScrState extends State<BusTravelersInfScr> {
  late List<TextEditingController> nameControllers;
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  @override
  void initState() {
    super.initState();
    if (phoneController.text == "") {
      nameControllers =
          List.generate(widget.number, (index) => TextEditingController());
    }
  }

  @override
  Widget build(BuildContext context) {
    return GWidgetAppBar(
        title: S.of(context).personalInformationTravelers,
        widget: BlocBuilder<TripsBloc, TripsState>(builder: (context, state) {
          if (state is BusReadyToBook) {
            return BusTravelersInfListView(
              number: widget.number,
              nameControllers: nameControllers,
              phoneController: phoneController,
              emailController:emailController,
              state: state,
            );
          } else {
            return SizedBox();
          }
        }));
  }
}
