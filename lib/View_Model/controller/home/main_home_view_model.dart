


import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../View/home/home_Screen.dart';
import '../../../View/profile_screen/user_profile_screen.dart';
import '../../../View/search_screen/search_screen.dart';

class MainHomeViewModel extends GetxController
{

  RxInt viewIndex=0.obs;

  final List<Widget> screens=[
    HomeScreen(),
    SearchScreen(),
    UserProfileScreen()
  ];

  void setIndex(int index)
  {
    viewIndex.value=index;
  }





}