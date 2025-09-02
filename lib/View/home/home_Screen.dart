

import 'package:cinefyy/View_Model/controller/general/general_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_glow/flutter_glow.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:icons_plus/icons_plus.dart';

import '../../View_Model/controller/home/home_view_model.dart';
import '../../View_Model/controller/login/login_view_model.dart';
import '../../View_Model/controller/user_profile/user_profile_view_model.dart';
import '../../res/Color/app_colors.dart';
import 'Widgets/home_Top_Rated.dart';
import 'Widgets/home_banner_widget.dart';
import 'Widgets/home_now_playing.dart';
import 'Widgets/home_up_coming_widget.dart';
import 'Widgets/my_logo.dart';
import 'Widgets/utils/my_text.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final homeModel=Get.put(HomeViewModel());
    final userAuth=Get.find<MyGeneralWork>();
    final loginVM=Get.put(LoginViewModel());

    final height =MediaQuery.of(context).size.height;
    final width =MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(

        decoration: BoxDecoration(

          gradient: LinearGradient(
              colors: [
                AppColors.homeColor1,
                AppColors.homeColor2,
                AppColors.homeColor3,
              ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          )

        ),
        
        child: Padding(
          padding: const EdgeInsets.only(top: 10,left: 8),
          child: ListView(
            children: [

              SizedBox(height: height*0.02,),


             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 MyLogo(height: height*0.08,width:width*0.3 ,),
                 InkWell(
                   onTap: (){
                     loginVM.logOut();

                   },
                   child: Padding(
                     padding: const EdgeInsets.only(right: 8),
                     child: ClipRRect(
                       borderRadius: BorderRadius.circular(15),
                       child: GlowContainer(
                         height:50 ,
                         width: 50,
                         glowColor: Colors.white,
                         spreadRadius:0.5,
                         blurRadius: 30,
                         child: Container(
                           decoration: BoxDecoration(
                               color: Colors.transparent,

                           ),
                           child: Center(
                               child: Icon(FontAwesome.arrow_right_from_bracket_solid,
                                 color:  Colors.pinkAccent,
                                 size: 28,
                               )
                           ),
                         ),

                       ),
                     ),
                   ),
                 )
               ],
             ),

              SizedBox(height: height*0.01,),

              // Welcome Text
              // Only the relevant part of HomeScreen
              Obx(() {
                final u = userAuth.user.value;
                final name = userAuth.userName.value;

                if (u == null) {
                  return Text(
                    "Loading user...",
                    style: GoogleFonts.acme(
                      textStyle: TextStyle(color: Colors.white, fontSize: 25),
                    ),
                  );
                }

                return Text(
                  "Welcome, ${(u.isGuest==true) ? 'Our Guest' : (name.isNotEmpty ? name : 'User')}",
                  style: GoogleFonts.acme(
                    textStyle: TextStyle(color: Colors.white, fontSize: 25),
                  ),
                );
              }),

              SizedBox(height: height*0.02,),

              HomeBannerWidget(height: height*0.22,width: width,),

              Mytext(title: "Top Rated:"),
              HomeTopRatedWidget(height: height*0.23,width: width*0.32,),

              Mytext(title: "Up Coming:"),
              HomeUpcomingWidget(height: height*0.23, width: width*0.32),


              Mytext(title: "Now in Cinema:"),
              HomeNowPlayingWidget(height: height*0.22, width: width-20)












            ],
          ),
        ),
      ),
    );
  }
}
