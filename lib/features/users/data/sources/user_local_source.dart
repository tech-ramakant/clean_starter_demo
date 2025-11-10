import 'dart:convert';

import 'package:clean_starter_demo/core/constants/app_pref_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_model.dart';

class UserLocalSource {

  Future<void> cacheUsers(List<UserModel> users) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = users.map((e) => e.toJson()).toList();
    prefs.setString(AppPrefKeys.CATCHED_USERS_PREF_KEY, jsonEncode(jsonList));
  }

  Future<List<UserModel>> getCachedUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(AppPrefKeys.CATCHED_USERS_PREF_KEY);
    if (data == null) return [];
    final jsonList = jsonDecode(data) as List;
    return jsonList.map((e) => UserModel.fromJson(e)).toList();
  }
}
