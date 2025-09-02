
import 'package:cinefyy/View/authentication/sign_up_view.dart';
import 'package:cinefyy/View/home/main_home.dart';
import 'package:cinefyy/res/route/routes_names.dart';
import 'package:get/get.dart';

import '../../View/authentication/login_view.dart';
import '../../View/home/home_Screen.dart';
import '../../View/movie_detail_screen/movie_detail_screen.dart';
import '../../View/onboarding/intro_screen.dart';
import '../../View/trailer_screen/movie_trailer_screen.dart';


class AppRoutes {

  static appRoutes()=>[
    GetPage(
        name: RoutesNames.introScreen,
        page: ()=>IntroScreen(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: Duration(milliseconds: 250)

    ),

    GetPage(
        name: RoutesNames.loginView,
        page: ()=>LoginView(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: Duration(milliseconds: 250)

    ),
    GetPage(
        name: RoutesNames.signUpView,
        page: ()=>SignUpView(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: Duration(milliseconds: 250)

    ),

    GetPage(
        name: RoutesNames.movieDetailView,
        page: ()=>MovieDetailScreen(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: Duration(milliseconds: 250)

    ),

    GetPage(
        name: RoutesNames.movieTrailerlView,
        page: ()=>MovieTrailerScreen(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: Duration(milliseconds: 250)

    ),

    GetPage(
        name: RoutesNames.homeView,
        page: ()=>MainHome(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: Duration(milliseconds: 250)

    ),










  ];


}