import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/save/domain/usecases/save_salon_uc.dart';

import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../save/presentation/controller/save_bloc.dart';

class SalonWidgetSaveIcon extends StatelessWidget {
  const SalonWidgetSaveIcon({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    return BlocBuilder<SaveBloc, SaveState>(
      buildWhen: (previous, current) =>
          previous.saveSalonRequestState != current.saveSalonRequestState,
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(10),
          child: InkWell(
            onTap: () {

              context.read<SaveBloc>().add(SaveSalonEvent(
                  saveSalonParameters: SaveSalonParameters(salonID: id)));
            },
            child: CircleAvatar(
              radius: 19,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: state.salonSaveList
                        .map((e) => e.id ?? 0)
                        .toList()
                        .contains(id)
                    ? Colors.orange
                    : Theme.of(context).scaffoldBackgroundColor,
                child: id == state.saveSalonID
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
