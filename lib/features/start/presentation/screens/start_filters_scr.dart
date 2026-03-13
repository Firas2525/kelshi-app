import 'package:flutter/material.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../configs/app_font_style.dart';
import '../../../../core/general_widgets/g_widget_navi_bottom.dart';
import '../../../../core/utils/assets_manager.dart';
import '../../../../core/utils/enums.dart';
import '../../../../generated/l10n.dart';
// Removed direct navigation imports — this screen now returns the selected category

final List<Map> data = [
  {
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Properties,
    'icon': ImgAsset.propertiesIcon,
    'background': ImgAsset.propertiesBackground
  },
  {
    'text': S.of(App.scaffoldMessengerKey.currentContext!).Salons,
    'icon': ImgAsset.salonsIcon,
    'background': ImgAsset.salonsBackground
  },
  {
    'text': S.of(App.scaffoldMessengerKey.currentContext!).transport,
    'icon': ImgAsset.transportIcon,
    'background': ImgAsset.transportBackground
  },
  {
    'text': S.of(App.scaffoldMessengerKey.currentContext!).cars,
    'icon': ImgAsset.carIcon,
    'background': ImgAsset.carBackground
  },
  {
    'text': S.of(App.scaffoldMessengerKey.currentContext!).healthcare,
    'icon': ImgAsset.clinicsIcon,
    'background': ImgAsset.clinicImage
  },
];

class StartFiltersScr extends StatelessWidget {
  const StartFiltersScr({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;
    return Column(
      children: [
        SizedBox(height: 40),
        Padding(
          padding: EdgeInsets.all(15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.arrow_back,
                      color: isLight ? Colors.black : Colors.white, size: 22)),
              Text(S.of(context).SearchFilters,
                  style: AppFontStyle(fontSize: 15, fontWeight: FontWeight.w400)
                      .getFontStyle()),
              SizedBox()
            ],
          ),
        ),
        Expanded(
          child: ListView(
            children: List.generate(
                data.length,
                (i) => InkWell(
                      onTap: () async {
                        ObjectType objectType = ObjectType.property;
                        if (i == 0) {
                          objectType = ObjectType.property;
                        } else if (i == 1) {
                          objectType = ObjectType.salon;
                        } else if (i == 2) {
                          objectType = ObjectType.transport;
                        } else if (i == 4) {
                          objectType = ObjectType.healthcare;
                        } else {
                          objectType = ObjectType.cars;
                        }

                        // Return the selected category to the caller.
                        Navigator.pop(context, objectType);
                      },
                      child: Container(
                        margin:
                            EdgeInsets.only(right: 25, left: 25, bottom: 25),
                        padding: EdgeInsets.symmetric(vertical: 25),
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 0.4),
                            color: Colors.grey[600]!.withValues(alpha: 0.69),
                            borderRadius: BorderRadius.circular(15)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: Icon(Icons.arrow_back_ios)),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(data[i]['icon'], width: 25),
                                  SizedBox(height: 5),
                                  Text(data[i]['text'],
                                      style: AppFontStyle(
                                              color: Colors.white,
                                              fontSize: 12.9,
                                              fontWeight: FontWeight.bold)
                                          .getFontStyle()),
                                ],
                              ),
                            ),
                            Expanded(child: SizedBox())
                          ],
                        ),
                      ),
                    )),
          ),
        )
      ],
    );
  }
}
