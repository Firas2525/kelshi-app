import 'package:flutter/material.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/general_widgets/g_widget_navi_bottom.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/cars/presentation/screens/cars_scr.dart';
import 'package:super_app/features/cars/presentation/widgets/cars_widgets/cars_body.dart';
import 'package:super_app/features/home/presentation/screens/home_scr.dart';

import '../../../../configs/app_font_style.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../generated/l10n.dart';

List<Map> data = [
  {
    'img': ImgAsset.propertiesBackground,
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Properties
  },
  {
    'img': ImgAsset.salonsBackground,
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Salons
  },
  {
    'img': ImgAsset.transportBackground,
    'text': S.of(App.scaffoldMessengerKey.currentContext!).transport
  },
  {
    'img': ImgAsset.carBackground,
    'text': S.of(App.scaffoldMessengerKey.currentContext!).cars
  },
  {
    'img': ImgAsset.pharmaciesBackground,
    'text': S.of(App.scaffoldMessengerKey.currentContext!).healthcare
  }
];

class StartWidgetServices extends StatelessWidget {
  const StartWidgetServices({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 420,
        child: GridView.count(
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 15,
          padding: const EdgeInsets.all(16),
          childAspectRatio: 3 / 2.2,
          children: List.generate(5, (i) {
            return InkWell(
              onTap: () async {
                ObjectType objectType = ObjectType.property;
                if (i == 0) {
                  objectType = ObjectType.property;
                  await Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScr(index: 0,),));
                } else if (i == 1) {
                  objectType = ObjectType.salon;
                  await Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScr(index: 2,),));
                } else if (i == 2) {
                  await Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScr(index: 1,),));
                  objectType = ObjectType.transport;
                } else if (i == 4) {
                  await Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScr(index: 4,),));
                  objectType = ObjectType.healthcare;
                } else {
                  await Navigator.of(context).push(MaterialPageRoute(builder: (context) => CarsScr(),));

                  objectType = ObjectType.cars;
                }
                /*  await Navigator.pushNamed(context, GWidgetNaviBottom.route,
                    arguments:
                        GWidgetNaviBottomArgu(objectType: objectType).toArgu());*/
              },
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    image: DecorationImage(
                        fit: BoxFit.cover, image: AssetImage(data[i]['img'])),
                    borderRadius: BorderRadius.circular(10)),
                child: Stack(
                  alignment: Alignment.bottomLeft,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 60,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.8),
                                Colors.transparent
                              ])),
                    ),
                    Padding(
                      padding: EdgeInsets.all(6.5),
                      child: Text(data[i]['text'],
                          style: AppFontStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600)
                              .getFontStyle()),
                    )
                  ],
                ),
              ),
            );
          }),
        ));
  }
}
