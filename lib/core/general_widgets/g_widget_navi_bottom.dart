import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/utils/assets_manager.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/presentation/screens/cars_scr.dart';
import 'package:super_app/features/home/presentation/controller/home_bloc.dart';
import 'package:super_app/features/home/presentation/screens/home_scr.dart';
import 'package:super_app/features/save/presentation/screens/saved_screen.dart';
import 'package:super_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:super_app/features/start/presentation/screens/start_scr.dart';

import '../../features/booked_appointments/presentation/screens/ba_screen.dart';
import '../../features/home_service/presentation/screens/hs_categories_scr.dart';
import '../../generated/l10n.dart';

class GWidgetNaviBottom extends StatefulWidget {
  const GWidgetNaviBottom({super.key});

  static const route = '/GWidgetNaviBottom';

  @override
  State<GWidgetNaviBottom> createState() => _GWidgetNaviBottomState();
}

class _GWidgetNaviBottomState extends State<GWidgetNaviBottom> {
  int indexChosen = 0;
  bool toHomeNav = false;
  List<Widget> _screens = [
    StartScr(),
    SavedScreen(),
    BaScreen(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    final data =
    ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    GWidgetNaviBottomArgu carsSearchArgu =
    GWidgetNaviBottomArgu(objectType: ObjectType.property);
    if (data != null) {
      carsSearchArgu = GWidgetNaviBottomArgu.fromArgu(data);
      switch (carsSearchArgu.objectType) {
        case ObjectType.property:
          _screens = [
            HomeScr(index: 0),
            SavedScreen(),
            BaScreen(),
            ProfileScreen(),
          ];
        case ObjectType.salon:
          _screens = [
            HomeScr(index: 2),
            SavedScreen(),
            BaScreen(),
            ProfileScreen()
          ];
        case ObjectType.transport:
          _screens = [
            HomeScr(index: 1),
            SavedScreen(),
            BaScreen(),
            ProfileScreen()
          ];
        case ObjectType.healthcare:
          _screens = [
            HomeScr(index: 4),
            SavedScreen(),
            BaScreen(),
            ProfileScreen()
          ];
        case ObjectType.cars:
          _screens = [CarsScr(), SavedScreen(), BaScreen(), ProfileScreen()];

        case ObjectType.homeservices:
          _screens = [
            HsCategoriesScr(),
            SavedScreen(),
            BaScreen(),
            ProfileScreen()
          ];

      }
    }

    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: BlocBuilder<HomeBloc, HomeState>(builder: (context, state) {
          return SafeArea(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Column(
                children: [
                  Expanded(
                      child: toHomeNav
                          ? StartScr()
                          : _screens[state.naviBottomIndex]),
                  Container(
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
                          // Divider(
                          //   color: Colors.white.withValues(alpha: 0.22),
                          //   height: 2,
                          // ),
                          Row(
                              children: List.generate(
                                  4,
                                      (index) => Expanded(
                                    child: Container(
                                      height: 3,
                                      margin: EdgeInsets.symmetric(
                                          horizontal: 20),
                                      decoration: BoxDecoration(
                                        color:
                                        index == state.naviBottomIndex
                                            ? AppColors.primary
                                            : Colors.transparent,
                                        borderRadius:
                                        const BorderRadius.only(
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
                                    imgPathNotActive:
                                    ImgAsset.homeIconNotActive,
                                    isChoosen: state.naviBottomIndex == 0,
                                    text: S.of(context).Home,
                                    onPress: () {
                                      context.read<HomeBloc>().add(
                                          ChangeNaviBottomIndexEvent(index: 0));
                                      /*  setState(() {
                                    indexChosen = 0;
                                    toHomeNav = true;
                                  });*/
                                    }),
                                BottomIcon(
                                    imgPathActive: ImgAsset.saveIconActive,
                                    imgPathNotActive:
                                    ImgAsset.saveIconNotActive,
                                    isChoosen: state.naviBottomIndex == 1,
                                    //indexChosen == 1,
                                    text: S.of(context).Save,
                                    onPress: () {
                                      context.read<HomeBloc>().add(
                                          ChangeNaviBottomIndexEvent(index: 1));
                                      /*setState(() {
                                    indexChosen = 1;
                                    toHomeNav = false;
                                  });*/
                                    }),
                                BottomIcon(
                                  imgPathActive:
                                  ImgAsset.appiontmentsIconActive,
                                  imgPathNotActive:
                                  ImgAsset.appiontmentsIconNotActive,
                                  isChoosen: state.naviBottomIndex == 2,
                                  text: S.of(context).appointments,
                                  onPress: () {
                                    context.read<HomeBloc>().add(
                                        ChangeNaviBottomIndexEvent(
                                            index:
                                            2)); /*
                                setState(() {
                                indexChosen = 2;

                                toHomeNav = false;
                              });*/
                                  },
                                ),
                                BottomIcon(
                                  imgPathActive: ImgAsset.profileIconActive,
                                  imgPathNotActive:
                                  ImgAsset.profileIconNotActive,
                                  isChoosen: state.naviBottomIndex == 3,
                                  text: S.of(context).Profile,
                                  onPress: () {
                                    context.read<HomeBloc>().add(
                                        ChangeNaviBottomIndexEvent(index: 3));
                                    /*
                                setState(() {
                                  indexChosen = 3;
                                  toHomeNav = false;
                                });*/
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ))
                ],
              ),
            ),
          );
        }));
  }
}

class BottomIcon extends StatelessWidget {
  const BottomIcon(
      {super.key,
        required this.text,
        required this.imgPathActive,
        required this.onPress,
        required this.imgPathNotActive,
        required this.isChoosen});

  final String text;
  final String imgPathActive;
  final String imgPathNotActive;
  final bool isChoosen;
  final Function() onPress;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Expanded(
      child: InkWell(
        onTap: onPress,
        splashColor: Theme.of(context).scaffoldBackgroundColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(isChoosen ? imgPathActive : imgPathNotActive,
                color: isChoosen
                    ? AppColors.primary
                    : isLight
                    ? Colors.grey.withValues(alpha: 0.75)
                    : Colors.white.withValues(alpha: 0.35),
                fit: BoxFit.contain,
                width: 26,
                height: 26),
            SizedBox(height: 4),
            Text(text,
                style: GoogleFonts.roboto(
                  color: isChoosen
                      ? AppColors.primary
                      : isLight
                      ? Colors.grey.withValues(alpha: 0.75)
                      : Colors.white.withValues(alpha: 0.35),
                  fontSize: 11,
                  height: 0,
                ))
          ],
        ),
      ),
    );
  }
}

class GWidgetNaviBottomArgu {
  final ObjectType objectType;

  GWidgetNaviBottomArgu({required this.objectType});

  Map<String, dynamic> toArgu() => {'objectType': objectType};

  factory GWidgetNaviBottomArgu.fromArgu(Map<String, dynamic> argu) {
    return GWidgetNaviBottomArgu(objectType: argu['objectType']);
  }
}

