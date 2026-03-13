import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/core/general_widgets/g_widget_loading.dart';
import 'package:super_app/core/utils/enums.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../generated/l10n.dart';
import '../../domain/usecases/get_service_uc.dart';
import '../controller/home_serv_bloc.dart';
import '../widgets/hs_book_widgets/hs_book_body.dart';

class HsBookScr extends StatelessWidget {
  const HsBookScr({super.key});
  static const route = '/HsBookScr';

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    final data =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    HsBookArgu hsBookArgu = HsBookArgu(serviceID: -1);
    if (data != null) {
      hsBookArgu = HsBookArgu.fromArgu(data);
    }

    return BlocProvider(
        create: (context) => sl<HomeServBloc>()
          ..add(GetServiceEvent(
              getServiceParameters:
                  GetServiceParameters(serviceID: hsBookArgu.serviceID))),
        child:
            BlocBuilder<HomeServBloc, HomeServState>(builder: (context, state) {
          if (state.homeServRequestState == RequestState.loading) {
            return Scaffold(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                body: GWidgetLoading(
                  isLoading: true,
                  body: SafeArea(
                      child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            left: 20, right: 20, top: 25, bottom: 22),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                                onTap: () => Navigator.pop(context),
                                child: Icon(Icons.arrow_back,
                                    color:
                                        isLight ? Colors.black : Colors.white,
                                    size: 25)),
                            // Text(S.of(context).BookNow,
                            //     style: AppFontStyle(
                            //             fontWeight: FontWeight.w400,
                            //             fontSize: 16)
                            //         .getFontStyle()),
                            SizedBox()
                          ],
                        ),
                      ),
                    ],
                  )),
                ));
          }
          return HsBookBody(
              homeServiceModel: state.serviceModel,
              reviewLoading:
                  state.servicesRequestState == RequestState.loading);
        }));
  }
}

class HsBookArgu {
  final int serviceID;

  HsBookArgu({required this.serviceID});

  Map<String, dynamic> toArgu() => {'serviceID': serviceID};

  factory HsBookArgu.fromArgu(Map<String, dynamic> argu) {
    return HsBookArgu(serviceID: argu['serviceID']);
  }
}
