import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/save/domain/usecases/save_car_uc.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../save/presentation/controller/save_bloc.dart';
import '../../../user/presentation/screens/login_scr.dart';

class CarWidgetSaveIcon extends StatelessWidget {
  const CarWidgetSaveIcon({super.key, required this.carID});
  final int carID;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    return BlocBuilder<SaveBloc, SaveState>(
      buildWhen: (previous, current) =>
          previous.saveCarRequestState != current.saveCarRequestState,
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(10),
          child: InkWell(
            onTap: () {
              if (App.userModel.token != null) {
                context.read<SaveBloc>().add(SaveCarEvent(
                    saveCarParameters: SaveCarParameters(carID: carID)));
              }else{
                Navigator.pushNamed(context, LoginScr.route);
              }
            },
            child: CircleAvatar(
              radius: 19,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: state.carSaveList
                        .map((e) => e.id ?? 0)
                        .toList()
                        .contains(carID)
                    ? Colors.orange
                    : Theme.of(context).scaffoldBackgroundColor,
                child: carID == state.saveCarID
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: GWidgetLoadingCircle(
                          color: isLight ? Colors.black : Colors.white,
                        ))
                    : Icon(
                        Icons.bookmark_add_outlined,
                        color: isLight ? Colors.black : Colors.white,
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}
