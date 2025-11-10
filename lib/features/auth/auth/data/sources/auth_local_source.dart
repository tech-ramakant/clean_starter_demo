import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/constants/app_pref_keys.dart';

abstract class AuthLocalSource {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
}

class AuthLocalSourceImpl implements AuthLocalSource {

  @override
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppPrefKeys.AUTH_TOKEN_PREF_KEY, token);
  }

  @override
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppPrefKeys.AUTH_TOKEN_PREF_KEY);
  }

  @override
  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppPrefKeys.AUTH_TOKEN_PREF_KEY);
  }

}
