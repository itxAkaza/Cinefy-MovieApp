

import 'package:shared_preferences/shared_preferences.dart';

import '../../../model/auth/user_data_model.dart';

class UserPreference
{
  Future<bool> saveUser(UserDataModel user) async
  {
    final sp = await SharedPreferences.getInstance();
    sp.setString("id", user.id ?? "");
    sp.setBool("isLogin", user.isLogin ?? false);
    sp.setBool("isGuest", user.isGuest ?? false);
    return true;


  }

  Future<UserDataModel> getUser() async
  {
    final sp = await SharedPreferences.getInstance();
    return UserDataModel(
      id: sp.getString("id"),
      isLogin: sp.getBool("isLogin") ?? false,
      isGuest: sp.getBool("isGuest") ?? false,
    );

  }

  Future<void> removeUser() async
  {
    print("clear ");
    final sp = await SharedPreferences.getInstance();
    sp.clear();
    print("clear end");
    return;
  }

}
