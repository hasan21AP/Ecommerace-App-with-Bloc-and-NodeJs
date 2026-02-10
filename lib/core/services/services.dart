import 'package:shared_preferences/shared_preferences.dart';

class AppServices {
  static final AppServices _instance = AppServices._internal();
  late SharedPreferences sharedPreferences;
  AppServices._internal();

  static AppServices get instance => _instance;

  Future<AppServices> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
    return this;
  }
}
