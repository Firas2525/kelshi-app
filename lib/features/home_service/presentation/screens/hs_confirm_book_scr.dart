import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/general_functions/g_fun_phone.dart';
import 'package:super_app/core/utils/enums.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../generated/l10n.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';
import '../controller/home_serv_bloc.dart';
import '../widgets/hs_book_widgets/hs_confirm_book_body.dart';

class HsConfirmBookScr extends StatelessWidget {
  const HsConfirmBookScr({super.key});
  static const route = '/HsConfirmBookScr';

  @override
  Widget build(BuildContext context) {
    final data =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    HsConfirmBookArgu hsBookArgu = HsConfirmBookArgu(
        datePicked: DateTime.now(), location: '', service: GModelService());
    if (data != null) {
      hsBookArgu = HsConfirmBookArgu.fromArgu(data);
    }

    return BlocProvider(
      create: (context) => sl<HomeServBloc>(),
      child: BlocConsumer<HomeServBloc, HomeServState>(
          listener: (context, state) async {
            if (state.homeServRequestState == RequestState.loaded) {
              App.snackBar(
                  body: S.of(context).bookingSuccessful, isSucess: true);
              if (hsBookArgu.service.business?.distinct == "1" &&
                  (hsBookArgu.service.providerPhone?.isNotEmpty ?? false)) {
                await GFunPhone(phoneNumber: hsBookArgu.service.providerPhone!)
                    .openWhatsApp(message: '''
السّلام عليكم ورحمة الله وبركاته،

أودّ تأكيد موعد حضوركم للقيام بالأعمال المتفق عليها في منزلي يوم ${DateFormat('yyyy-MM-dd', 'en').format(state.bookParameters.date ?? DateTime.now())} في تمام الساعة ${state.bookParameters.time}.

العنوان: ${state.bookParameters.address ?? ''}

يرجى التكرّم بتأكيد استلام هذه الرسالة وإبلاغي في حال وجود أي تعديل على الموعد.

مع خالص الشكر والتقدير.
''');
              }
              Navigator.pop(context);
              Navigator.pop(context);
            }
          },
          listenWhen: (previous, current) =>
              previous.homeServRequestState != current.homeServRequestState,
          builder: (context, state) {
            return HsConfirmBookBody(
                loading: state.homeServRequestState == RequestState.loading,
                location: hsBookArgu.location,
                datePicked: hsBookArgu.datePicked,
                serviceID: hsBookArgu.service.id ?? -1,
                service: hsBookArgu.service.name ?? '');
          }),
    );
  }
}

class HsConfirmBookArgu {
  final String location;
  final DateTime datePicked;
  final GModelService service;

  HsConfirmBookArgu({
    required this.location,
    required this.datePicked,
    required this.service,
  });

  Map<String, dynamic> toArgu() =>
      {'datePicked': datePicked, 'location': location, 'service': service};

  factory HsConfirmBookArgu.fromArgu(Map<String, dynamic> argu) {
    return HsConfirmBookArgu(
        datePicked: argu['datePicked'],
        location: argu['location'],
        service: argu['service']);
  }
}
