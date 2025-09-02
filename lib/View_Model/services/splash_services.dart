
import 'dart:async';


import 'package:get/get.dart';

import '../../res/route/routes_names.dart';
import '../controller/user_prefernce/user_preference_view_model.dart';

class SplashServices {
  final userPref = UserPreference();

  void isLogin() async {
    final user = await userPref.getUser();

    if (user.isLogin == false || user.isLogin.toString()=="null" )
    {

    } else {
      Get.offAllNamed(RoutesNames.homeView);
    }
  }
}
