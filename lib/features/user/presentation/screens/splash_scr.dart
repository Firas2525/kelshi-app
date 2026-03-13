import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:super_app/app.dart';
import 'package:super_app/core/general_widgets/g_widget_animation_opacity.dart';
import 'package:super_app/core/general_widgets/g_widget_navi_bottom.dart';
import 'package:super_app/core/network/local_shared.dart';
import 'package:super_app/core/utils/app_api.dart';
import 'package:super_app/core/utils/assets_manager.dart';
import 'package:super_app/features/user/presentation/screens/onboard_scr.dart';
import 'package:super_app/features/user/presentation/screens/welcome_scr.dart';
import 'package:http/http.dart' as http;

class SplashScr extends StatelessWidget {
  const SplashScr({super.key});
  static const route = '/SplashScr';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFF3F3F3),
      body: GWidgetAnimationOpacity(
          onEnd: () async {
            await getPriceRanges();
            //TODO
            // final data = await _getVersionCode();
            // if (data.$1) {
            // UserWidgetUpdateAlert().showPersistentUpdate(data.$2);
            //   if (data.$2) {
            //     return;
            //   }
            // }
            bool isOnBoard = LocalShared.getOnBoarding();
            if (isOnBoard) {
              bool isAuth = LocalShared.getUser();
              if (isAuth) {
                await Navigator.pushReplacementNamed(
                    context, GWidgetNaviBottom.route);
              } else {
                await Navigator.pushReplacementNamed(context, WelcomeScr.route);
              }
            } else {
              await Navigator.pushReplacementNamed(context, OnboardScr.route);
            }
          },
          widgetOpacity: Center(child: Image.asset(ImgAsset.logo, width: 220)),
          seconds: 2),
    );
  }
}

Future<void> getPriceRanges() async {
  List<String> types = ['property', 'car', 'home_services'];
  List<RangeValues> ranges = [];
  for (var type in types) {
    try {
      final res = await http.get(
          Uri.parse(AppApi.getPriceRanges)
              .replace(queryParameters: {'type': type}),
          headers: {
            'Accept': 'application/json',
            'currency_id': '1',
          });
      log('TYPE:$type  --  ${res.body}');
      if (res.statusCode == 200 || res.statusCode == 201) {
        Map data = jsonDecode(res.body);

        if (data['status'] == false) {
          ranges.add(RangeValues(0, 800000));
        } else {
          ranges.add(RangeValues(
              num.parse(data['data']['min_price'].toString()).toDouble(),
              num.parse(data['data']['max_price'].toString()).toDouble()));
        }
      } else {
        ranges.add(RangeValues(0, 800000));
      }
    } catch (e) {
      ranges.add(RangeValues(0, 800000));
    }
  }
  App.propertiesPriceRange = ranges[0];
  App.carsPriceRange = ranges[1];
  App.homeServicesPriceRange = ranges[2];
}

Future<(bool, bool)> _getVersionCode() async {
  try {
    final packageInfo = await PackageInfo.fromPlatform();

    String version = packageInfo.version; // e.g. "1.53.0"
    String buildNumber = packageInfo.buildNumber; // e.g. "66"
    String fullVersion = "$version+$buildNumber"; // "1.53.0+66"

    final res = await http.post(Uri.parse(AppApi.getVersionCode), headers: {
      'Accept': 'application/json',
    });
    log('message: ${res.body}');
    if (res.statusCode == 200 || res.statusCode == 201) {
      String androidNumber = '';
      String iosNumber = '';
      bool force = true;

      androidNumber = jsonDecode(res.body)['data']['version_android'];
      iosNumber = jsonDecode(res.body)['data']['version_ios'];
      force = jsonDecode(res.body)['data']['force'] == '1';

      if (Platform.isAndroid) {
        return (androidNumber != fullVersion, force);
      }
      return (iosNumber != fullVersion, force);
    }
    return (false, false);
  } catch (e) {
    throw (false, false);
  }
}
