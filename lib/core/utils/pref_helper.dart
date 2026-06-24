import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/driver/models/driver_model.dart';

class PrefHelper {
  static const String _driverKey = 'driver_data';

  static Future<void> saveDriver(Driver driver) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_driverKey, jsonEncode(driver.toMap()));
  }

  static Future<Driver?> getDriver() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_driverKey);
    if (data != null) {
      return Driver.fromMap(jsonDecode(data));
    }
    return null;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_driverKey);
  }
}
