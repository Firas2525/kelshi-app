import 'dart:convert';

import 'package:super_app/app.dart';

import '../../features/profile/data/models/currency_model.dart';
import '../../features/user/data/models/user_model/user_model.dart';

class LocalShared {
  static Future<void> setUserModel(UserModel user) async {
    await App.prefs.setString('user', jsonEncode(user.toJson()));
  }

  static bool getUser() {
    if (App.prefs.containsKey('user')) {
      UserModel userModel =
          UserModel.fromJson(jsonDecode(App.prefs.getString('user')!));
      App.userModel = userModel;
      return true;
    }
    return false;
  }

  static bool getOnBoarding() {
    if (App.prefs.containsKey('onboard')) {
      return App.prefs.getBool('onboard')!;
    }
    return false;
  }

  static Future<void> setOnBoarding() async {
    await App.prefs.setBool('onboard', true);
  }

  static Future<void> logout() async {
    await App.prefs.remove('user');
  }

  static Future<void> setCurrency(CurrencyModel cur) async {
    await App.prefs.setString('cur', jsonEncode(cur.toJson()));
  }

  static CurrencyModel? getCurrency() {
    final data = App.prefs.getString('cur');
    if (data != null) {
      return CurrencyModel.fromJson(jsonDecode(data));
    }
    return null;
  }
}
