import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../core/general_widgets/g_widget_loading.dart';
import '../../../../save/domain/usecases/save_prop_uc.dart';
import '../../../../save/presentation/controller/save_bloc.dart';

class PropWidgetSaveIcon extends StatelessWidget {
  const PropWidgetSaveIcon({super.key, required this.propID});
  final int propID;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    return BlocBuilder<SaveBloc, SaveState>(
      buildWhen: (previous, current) =>
          previous.savePropRequestState != current.savePropRequestState,
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(10),
          child: InkWell(
            onTap: () {
              context.read<SaveBloc>().add(SavePropEvent(
                  savePropParameters: SavePropParameters(propID: propID)));
            },
            child: CircleAvatar(
              radius: 19,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: state.propSaveList
                        .map((e) => e.id ?? 0)
                        .toList()
                        .contains(propID)
                    ? Colors.orange
                    : Theme.of(context).scaffoldBackgroundColor,
                child: propID == state.savePropID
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
