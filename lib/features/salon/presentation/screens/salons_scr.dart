import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';

import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_infinit_list.dart';
import '../../../../generated/l10n.dart';
import '../../../home/domain/usecases/get_salons_uc.dart';
import '../../../home/presentation/controller/home_bloc.dart';
import '../widgets/salon_widget_card.dart';

class SalonsScr extends StatefulWidget {
  const SalonsScr(
      {super.key,
      required this.salonList,
      required this.isSalonLoading,
      required this.isSalonEnd});
  final List<SalonModel> salonList;
  final bool isSalonLoading;
  final bool isSalonEnd;

  @override
  State<SalonsScr> createState() => _SalonsScrState();
}

class _SalonsScrState extends State<SalonsScr> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: widget.salonList.isEmpty && !widget.isSalonLoading
            ? Center(
                child: Text(S.of(context).no_salons,
                    style:
                        AppFontStyle(fontSize: 15, fontWeight: FontWeight.bold)
                            .getFontStyle()))
            : GWidgetInfinteList(
                isEnd: widget.isSalonEnd,
                isScroll: true,
                isLoading: widget.isSalonLoading,
                onEnd: () {
                  context.read<HomeBloc>().add(GetSalonEvent(
                      getSalonParameters: GetSalonsParameters(
                          paramsModel: context
                              .read<HomeBloc>()
                              .state
                              .salonParamsModel)));
                },
                items: List.generate(widget.salonList.length,
                    (index) => SalonWidgetCard(salon: widget.salonList[index])),
              ));
  }
}
