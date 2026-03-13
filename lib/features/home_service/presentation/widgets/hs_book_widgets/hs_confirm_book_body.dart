import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/features/home_service/presentation/controller/home_serv_bloc.dart';
import 'package:super_app/features/salon/domain/usecases/book_salon_uc.dart';

import '../../../../../app.dart';
import '../../../../../core/general_widgets/g_widget_txt_field.dart';
import '../../../../../generated/l10n.dart';
import '../../../../booked_appointments/presentation/screens/book_info_scr.dart';

class HsConfirmBookBody extends StatefulWidget {
  const HsConfirmBookBody(
      {super.key,
      required this.location,
      required this.datePicked,
      required this.service,
      required this.serviceID,
      required this.loading});
  final String location;
  final DateTime datePicked;
  final int serviceID;
  final String service;
  final bool loading;

  @override
  State<HsConfirmBookBody> createState() => _HsConfirmBookBodyState();
}

class _HsConfirmBookBodyState extends State<HsConfirmBookBody> {
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController address = TextEditingController();

  String getTimeFromDateTime(DateTime dateTime) {
    final hasTime = dateTime.hour != 0 ||
        dateTime.minute != 0 ||
        dateTime.second != 0 ||
        dateTime.millisecond != 0 ||
        dateTime.microsecond != 0;

    if (!hasTime) {
      return 'There is no time in this date';
    }

    return DateFormat('hh:mm a', 'en').format(dateTime);
  }

  @override
  void initState() {
    email = TextEditingController(text: App.userModel.user?.email ?? '');
    phone = TextEditingController(text: App.userModel.user?.phone ?? '');
    address = TextEditingController(
        text: App.userModel.user?.address?.firstOrNull ?? '');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BookInfoScr(
        location: widget.location,
        dateTime: widget.datePicked,
        service: widget.service,
        serviceType: '',
        onBook: () {
          if (email.text.isEmpty) {
            App.snackBar(body: S.of(context).EmailRequired, isSucess: false);
            return;
          }
          if (phone.text.isEmpty) {
            App.snackBar(
                body: S.of(context).phone_number_is_required, isSucess: false);
            return;
          }
          if (address.text.isEmpty) {
            App.snackBar(
                body: S.of(context).address_is_required, isSucess: false);
            return;
          }
          context.read<HomeServBloc>().add(BookHomeServEvent(
              bookParameters: BookParameters(
                  date: widget.datePicked,
                  servicesID: widget.serviceID,
                  address: address.text,
                  type: 'home_visit',
                  time: getTimeFromDateTime(widget.datePicked))));
        },
        bottomwidget: Column(
          children: [
            GWidgetTxtField(
                hintTxt: '', title: S.of(context).Address, controller: address),
            SizedBox(height: 15),
          ],
        ),
        isLoading: widget.loading,
        email: email,
        phone: phone);
  }
}
