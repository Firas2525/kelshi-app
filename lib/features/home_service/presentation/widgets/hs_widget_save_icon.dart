import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/save/domain/usecases/save_hs_uc.dart';

import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../core/general_widgets/g_widget_loading.dart';
import '../../../save/presentation/controller/save_bloc.dart';
import '../../../user/presentation/screens/login_scr.dart';

class HsWidgetSaveIcon extends StatelessWidget {
  const HsWidgetSaveIcon({super.key, required this.id, this.padding});
  final int id;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    return BlocBuilder<SaveBloc, SaveState>(
      buildWhen: (previous, current) =>
          previous.saveHsRequestState != current.saveHsRequestState,
      builder: (context, state) {
        return Padding(
          padding: padding ?? EdgeInsets.all(10),
          child: InkWell(
            onTap: () {
              App.userModel.token != null
                  ?
              context.read<SaveBloc>().add(SaveHomeServiceEvent(
                  saveHsParameters: SaveHsParameters(homeServiceID: id)))
                  : Navigator.pushNamed(context, LoginScr.route);
            },
            child: CircleAvatar(
              radius: 19,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 18,
                backgroundColor:
                    state.hsSaveList.map((e) => e.id ?? 0).toList().contains(id)
                        ? Colors.orange
                        : Theme.of(context).scaffoldBackgroundColor,
                child: id == state.saveHsID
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
