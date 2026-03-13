import 'package:flutter/material.dart';
import 'package:super_app/features/trip/presentation/widgets/trip_widgets/select_item.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';

class CarOrBusWidget extends StatefulWidget {
  CarOrBusWidget(
      {super.key,
      required this.isBus,
      required this.function1,
      required this.function2});

  bool isBus = false;
  final Function function1;
  final Function function2;

  @override
  State<CarOrBusWidget> createState() => _CarOrBusWidgetState();
}

class _CarOrBusWidgetState extends State<CarOrBusWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100), color: Colors.white),
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Expanded(
              child: SelectItem(
            text: S.of(context).PrivateCar,
            isChosen: !widget.isBus,
            imgPath: ImgAsset.carIcon,
            function: () {
              widget.function1();
            },
          )),
          Expanded(
              child: SelectItem(
            text: S.of(context).bus,
            isChosen: widget.isBus,
            imgPath: ImgAsset.bus2Icon,
            function: () {
              widget.function2();
            },
          ))
        ],
      ),
    );
  }
}
