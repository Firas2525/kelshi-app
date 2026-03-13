import 'package:flutter/material.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/features/booked_appointments/data/models/appoint_model/appoint_model.dart';
import 'package:super_app/features/booked_appointments/presentation/widgets/ba_widget_card.dart';
import 'package:super_app/features/order/screens/cart_screen.dart';
import 'package:super_app/features/profile/presentation/widgets/logs_widgets/logs_widget_top.dart';

import '../../../../generated/l10n.dart';

class LogsScreen extends StatefulWidget {
  const LogsScreen({super.key});
  static const route = '/LogsScreen';

  @override
  State<LogsScreen> createState() => _LogsScreenState();
}

class _LogsScreenState extends State<LogsScreen> {
  int indexNavi = 0;

  @override
  Widget build(BuildContext context) {
    return GWidgetAppBar(
        title: S.of(context).ActivityLog,
        widget: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              LogsWidgetTop(
                  indexPicked: indexNavi,
                  onPress: (index) => setState(() {
                        indexNavi = index;
                      })),
              SizedBox(height: 20),
              Expanded(
                  child: ListView(
                children: List.generate(
                    12,
                    (index) => BaWidgetCard(
                        appointModel: AppointModel(),
                        // objectType: indexNavi == 0
                        //     ? ObjectType.property
                        //     : ObjectType.salon,
                        onPress: () async {
                          await Navigator.pushNamed(
                            context,
                            CartScreen.route,
                            arguments: CartScreenArguments(
                                    isOrderDetail: true, isSummary: true)
                                .toArgu(),
                          );
                        })),
              ))
            ],
          ),
        ));
  }
}
