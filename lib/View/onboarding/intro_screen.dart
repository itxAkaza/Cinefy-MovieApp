
import 'package:cinefyy/View/onboarding/widgets/Liquid_Glass_Button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../View_Model/controller/intro/onboarding_View_Model.dart';
import '../../View_Model/services/splash_services.dart';
import '../../res/route/routes_names.dart';
import 'onboarding_1_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'onboarding_2_screen.dart';
import 'onboarding_3_screen.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {

  SplashServices services=SplashServices();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    services.isLogin();
  }




  final onBoardingModel=Get.put(OnBoardingViewModel());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(
        children: [
          PageView(
            controller: onBoardingModel.controller,
            onPageChanged: (value){
              !(value==2)?onBoardingModel.makeLast(false):onBoardingModel.makeLast(true) ;
            },
            children: [
              Onboarding1Screen(),
              Onboarding2Screen(),
              Onboarding3Screen(),
            ],

          ),

          Container(
            alignment: Alignment(0,0.75),
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LiquidGlassButton(label: "Skip", onTap:
                    ()=>onBoardingModel.controller.jumpToPage(2)
                ),

                SmoothPageIndicator(
                    controller: onBoardingModel.controller,
                    count: 3,
                  effect: WormEffect(
                    dotColor: Colors.white.withAlpha(50),
                    activeDotColor: Colors.white,
                    dotWidth: 14,
                    dotHeight: 14
                  ),

                ),

                Obx((){
                  return onBoardingModel.isLast==true
                      ?
                  LiquidGlassButton(label: "Login", onTap:
                      ()=>Get.offAllNamed(RoutesNames.loginView)
                  ) :

                  LiquidGlassButton(label: "Next", onTap:
                      ()=>onBoardingModel.controller.nextPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn)
                  );


                })


              ],
            ),
          )
        ],
      ),
    );
  }
}
