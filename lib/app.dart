import 'package:flutter/material.dart';
import 'package:super_app/features/user/data/models/city_model.dart';
import 'package:super_app/features/user/data/models/user_model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/general_widgets/g_widget_snackbar.dart';
import 'features/profile/data/models/currency_model.dart';

class App {
  static GlobalKey<NavigatorState> scaffoldMessengerKey =
      GlobalKey<NavigatorState>();

  static final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

  static late SharedPreferences prefs;

  static Future snackBar(
          {required String body,
          required bool isSucess,
          BuildContext? context}) async =>
      await GWidgetSnackBar(
              body: body,
              context: context ?? scaffoldMessengerKey.currentState!.context,
              isSucess: isSucess)
          .showSnackBar();
  static Language lang = Language(id: 1);

  static UserModel userModel = UserModel();
  static UserModel userModelContainer = UserModel();
  static List<CityModel> cities = [];
  static List<CurrencyModel> currencies = [];
  static int? cityID;

  static RangeValues propertiesPriceRange = RangeValues(0, 0);
  static RangeValues carsPriceRange = RangeValues(0, 0);
  static RangeValues homeServicesPriceRange = RangeValues(0, 0);

  static const int rowCountHttp = 6;
}

class Language {
  int id;

  Language({required this.id});

  setArID() => id = 1;
  setEnID() => id = 2;
}
