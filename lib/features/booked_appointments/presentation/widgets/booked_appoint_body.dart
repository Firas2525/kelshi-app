import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/booked_appointments/presentation/controller/appoint_bloc.dart';
import 'package:super_app/features/trip/presentation/controller/trip_bloc.dart';
import 'package:super_app/features/trip/presentation/controller/trip_event.dart';

import '../../../../app.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_app_bar_icon.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';
import '../../../trip/presentation/screens/saved_trips_scr.dart';
import '../../data/models/appoint_model/appoint_model.dart';
import '../screens/ba_info_screen.dart';
import 'ba_widget_card.dart';
import 'ba_widget_top_navi.dart';

class BookedAppointBody extends StatefulWidget {
  const BookedAppointBody(
      {super.key,
      required this.appointList,
      required this.isLoading,
      required this.deleteLoading,
      required this.declineAppointID});
  final List<AppointModel> appointList;
  final bool isLoading;
  final bool deleteLoading;
  final int declineAppointID;

  @override
  State<BookedAppointBody> createState() => _BookedAppointBodyState();
}

class _BookedAppointBodyState extends State<BookedAppointBody> {
  int indexNavi = 0;
  int indexSelect = 0;

  @override
  void initState() {
    if (App.userModel.token != null) {
      context
          .read<AppointBloc>()
          .add(GetAppointListEvent(noParameters: NoParameters()));
      context.read<TripsBloc>().add(GetBookedTrips());
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<AppointModel> progress = List.from(widget.appointList);
    progress.removeWhere(
        (element) => !(element.status?.id == 1 || element.status?.id == 3));
    List<AppointModel> complete = List.from(widget.appointList);
    complete.removeWhere((element) => !(element.status?.id == 5));
    List<AppointModel> decline = List.from(widget.appointList);
    decline.removeWhere((element) => !(element.status?.id == 6));
    print(progress);
    if (indexSelect == 0) {
      complete.removeWhere(
          (element) => (element.service?.business?.type != 'salon'));
      progress.removeWhere(
          (element) => (element.service?.business?.type != 'salon'));
      decline.removeWhere(
          (element) => (element.service?.business?.type != 'salon'));
    } else if (indexSelect == 2) {
      complete.removeWhere(
          (element) => (element.doctor==null));
      progress.removeWhere(
          (element) => (element.doctor==null));
      decline.removeWhere(
          (element) => (element.doctor==null));
    } else if (indexSelect == 3) {
      complete.removeWhere(
          (element) => (element.service?.business?.type != 'home_services'));
      progress.removeWhere(
          (element) => (element.service?.business?.type != 'home_services'));
      decline.removeWhere(
          (element) => (element.service?.business?.type != 'home_services'));
    }
    print("prog");
print(progress);
    return GWidgetAppBarIcon(
        imgAsset: ImgAsset.appiontmentsIconActive,
        title: Text(
          S.of(context).MyBookedAppointments,
          style: AppFontStyle(fontSize: 19, fontWeight: FontWeight.bold)
              .getFontStyle(),
        ),/*
        bottomWidget: BaWidgetTopNavi(
          indexPicked: indexNavi,
          onSelect: (index) {
            setState(() {
              indexSelect = index;
            });
          },
          onPick: (index) {
            setState(() {
              indexNavi = index;
            });
          },
          indexSelected: indexSelect,
        ),*/
        body: /*indexSelect == 1
            ? */SavedTripsScr(indexSelected: indexSelect)
           /* : GWidgetLoading(
                isLoading: widget.isLoading && widget.appointList.isEmpty,
                body: Padding(
                  padding: EdgeInsets.only(left: 20, right: 20, top: 20),
                  child:
                  !widget.isLoading &&
                              (indexNavi == 0 && progress.isEmpty) ||
                          (indexNavi == 1 && complete.isEmpty) ||
                          (indexNavi == 2 && decline.isEmpty)
                      ? Center(
                          child: Text(S.of(context).no_appointments,
                              style: AppFontStyle().getFontStyle()),
                        )
                      :
                      ListView(
                          children: List.generate(
                              indexNavi == 0
                                  ? progress.length
                                  : indexNavi == 1
                                      ? complete.length
                                      : decline.length,
                              (index) => BaWidgetCard(
                                    appointModel: indexNavi == 0
                                        ? progress[index]
                                        : indexNavi == 1
                                            ? complete[index]
                                            : decline[index],
                                    onPress: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => BaInfoScreen(),
                                        )),
                                    deleteLoading: indexNavi == 0 &&
                                        progress[index].id ==
                                            widget.declineAppointID &&
                                        widget.deleteLoading,
                                  ))),
                ),
              )*/);
  }
}
