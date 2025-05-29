

import 'package:shared_preferences/shared_preferences.dart';

import 'local_config.dart';

class SpUtil {
  static SpUtil? _instance;
  static SharedPreferences? _spf;

  static Future<SpUtil> get instance async {
    return await getInstance();
  }



  SpUtil._();

  Future _init() async {
    _spf = await SharedPreferences.getInstance();
  }

  static Future<SpUtil> getInstance() async {
    _instance ??= SpUtil._();
    if (_spf == null) {
      await _instance!._init();
    }
    return _instance!;
  }

  static bool _beforeCheck() {
    if (_spf == null) {
      return true;
    }
    return false;
  }

  bool hasKey(String key) {
    Set keys = getKeys()!;
    return keys.contains(key);
  }

  Set<dynamic>? getKeys() {
    if (_beforeCheck()) return null;
    return _spf!.getKeys();
  }

  get(String key) {
    if (_beforeCheck()) return null;
    return _spf!.get(key);
  }

  getString(String key) {
    if (_beforeCheck()) return null;
    return _spf!.getString(key);
  }

  Future<bool>? putString(String key, String value) {
    if (_beforeCheck()) return null;
    return _spf!.setString(key, value);
  }

  bool? getBool(String key) {
    if (_beforeCheck()) return false;
    return _spf!.getBool(key);
  }

  Future<bool>? putBool(String key, bool value) {
    if (_beforeCheck()) return null;
    return _spf!.setBool(key, value);
  }

  int? getInt(String key) {
    if (_beforeCheck()) return null;
    return _spf!.getInt(key);
  }

  Future<bool>? putInt(String key, int value) {
    if (_beforeCheck()) return null;
    return _spf!.setInt(key, value);
  }

  double? getDouble(String key) {
    if (_beforeCheck()) return null;
    return _spf!.getDouble(key);
  }

  Future<bool>? putDouble(String key, double value) {
    if (_beforeCheck()) return null;
    return _spf!.setDouble(key, value);
  }

  List<dynamic>? getStringList(String key) {
    return _spf!.getStringList(key);
  }

  Future<void>? putStringList(String key, List<String> value) {
    if (_beforeCheck()) return null;
    return _spf!.setStringList(key, value);
  }

  dynamic getDynamic(String key) {
    if (_beforeCheck()) return null;
    return _spf!.get(key);
  }

  Future<bool>? remove(String key) {
    if (_beforeCheck()) return null;
    return _spf!.remove(key);
  }

  Future<bool>? clear() {
    if (_beforeCheck()) return null;
    return _spf!.clear();
  }
}

getSpData() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  LocalDataBase.name = prefs.getString(LocalConfig.name);
  LocalDataBase.email = prefs.getString(LocalConfig.email);
  LocalDataBase.image = prefs.getString(LocalConfig.image);
  LocalDataBase.dob = prefs.getString(LocalConfig.dob);
  LocalDataBase.plan = prefs.getString(LocalConfig.plan) ?? "Free";
  LocalDataBase.fcmToken = prefs.getString(LocalConfig.fcmToken);
  LocalDataBase.password = prefs.getString(LocalConfig.password);
  LocalDataBase.loginType = prefs.getString(LocalConfig.loginType);
  LocalDataBase.rememberCred = prefs.getBool(LocalConfig.rememberCred) ?? false;
  LocalDataBase.userId = prefs.getString(LocalConfig.userId);
  LocalDataBase.isEmailVerified = prefs.getBool(LocalConfig.isEmailVerified);
}

class Preferences {
  static const String keyUserId = 'Intro';
  static const String trailOver = 'TrailOver';

  Future<void> setIntroView(bool flag) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(keyUserId, flag);
  }

  Future<bool> getIntroView() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool result = prefs.getBool(keyUserId) ?? false;
    return result;
  }

  Future<void> setTrailOver(int flag) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt(trailOver, flag);
  }

  Future<int> getTrailOver() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int result = prefs.getInt(trailOver) ?? 1;
    return result;
  }


}
