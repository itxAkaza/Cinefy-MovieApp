
import 'package:cinefyy/View_Model/controller/general/general_view_model.dart';
import 'package:cinefyy/res/Color/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

import '../../View_Model/controller/home/main_home_view_model.dart';

class MainHome extends StatelessWidget {
  const MainHome({super.key});

  @override
  Widget build(BuildContext context) {

    final mainViewModel=Get.put(MainHomeViewModel());
    Get.put(MyGeneralWork());

    return Scaffold(

      body:Obx((){
        return mainViewModel.screens[mainViewModel.viewIndex.value];
      }) ,


      bottomNavigationBar:Container(
        color: AppColors.homeColor1,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 8),

          child: GNav(
              onTabChange:mainViewModel.setIndex,
              selectedIndex: mainViewModel.viewIndex.value,

              color: Colors.pinkAccent,// Button color
              backgroundColor: AppColors.homeColor1,//actual back color
              tabBackgroundColor: Colors.pinkAccent.withOpacity(0.7),//on tap of icon color
              activeColor: Colors.white,//color of text
              padding: const EdgeInsets.all(16),
              tabShadow: [BoxShadow(color: Colors.white.withAlpha(8), blurRadius: 10,spreadRadius: 5)],

              gap: 11,
              tabs:const [
                GButton(icon: Icons.home_outlined,
                    text: "Home"
                ),

                GButton(icon: Icons.category,
                  text: "Genre",
                ),

                GButton(
                  icon: Icons.person,
                  text: "Profile",
                ),
              ]
          ),
        ),
      ) ,

    );
  }
}
