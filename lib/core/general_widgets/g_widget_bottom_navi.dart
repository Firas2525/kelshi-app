import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../configs/app_colors.dart';
import '../../features/home/presentation/controller/home_bloc.dart';
import '../../generated/l10n.dart';
import '../utils/assets_manager.dart';
import 'g_widget_navi_bottom.dart';

class GWidgetBottomNavi extends StatelessWidget {
  const GWidgetBottomNavi({super.key});

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return BlocConsumer<HomeBloc, HomeState>(listener: (context, state) {
      if (state.naviBottomIndex != 0) {
        Navigator.of(context).pushNamedAndRemoveUntil(
          GWidgetNaviBottom.route,
          (Route<dynamic> route) => false,
        );
      }
    }, builder: (context, state) {
      return Container(
          decoration: BoxDecoration(
            color: isLight ? Colors.white : null,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isLight
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 9,
                      spreadRadius: 2,
                      offset: const Offset(2, 2),
                    ),
                  ]
                : null,
          ),
          width: double.infinity,
          height: 69,
          child: Column(
            children: [
              Row(
                  children: List.generate(
                      4,
                      (index) => Expanded(
                            child: Container(
                              height: 3,
                              margin: EdgeInsets.symmetric(horizontal: 20),
                              decoration: BoxDecoration(
                                color: index == state.naviBottomIndex
                                    ? AppColors.primary
                                    : Colors.transparent,
                                borderRadius: const BorderRadius.only(
                                  bottomLeft: Radius.circular(4),
                                  bottomRight: Radius.circular(4),
                                ),
                              ),
                            ),
                          ))),
              Container(
                margin: EdgeInsets.only(top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    BottomIcon(
                        imgPathActive: ImgAsset.homeIconActive,
                        imgPathNotActive: ImgAsset.homeIconNotActive,
                        isChoosen: state.naviBottomIndex == 0,
                        text: S.of(context).Home,
                        onPress: () {
                          Navigator.of(context).pop();
                          context
                              .read<HomeBloc>()
                              .add(ChangeNaviBottomIndexEvent(index: 0));
                        }),
                    BottomIcon(
                        imgPathActive: ImgAsset.saveIconActive,
                        imgPathNotActive: ImgAsset.saveIconNotActive,
                        isChoosen: state.naviBottomIndex == 1,
                        text: S.of(context).Save,
                        onPress: () {
                          context
                              .read<HomeBloc>()
                              .add(ChangeNaviBottomIndexEvent(index: 1));
                        }),
                    BottomIcon(
                      imgPathActive: ImgAsset.appiontmentsIconActive,
                      imgPathNotActive: ImgAsset.appiontmentsIconNotActive,
                      isChoosen: state.naviBottomIndex == 2,
                      text: S.of(context).appointments,
                      onPress: () {
                        context
                            .read<HomeBloc>()
                            .add(ChangeNaviBottomIndexEvent(index: 2));
                      },
                    ),
                    BottomIcon(
                      imgPathActive: ImgAsset.profileIconActive,
                      imgPathNotActive: ImgAsset.profileIconNotActive,
                      isChoosen: state.naviBottomIndex == 3,
                      text: S.of(context).Profile,
                      onPress: () {
                        context
                            .read<HomeBloc>()
                            .add(ChangeNaviBottomIndexEvent(index: 3));
                      },
                    ),
                  ],
                ),
              ),
            ],
          ));
    });
  }
}
