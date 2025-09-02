
import 'package:cinefyy/View/home/Widgets/utils/my_reuse_vertical_movie_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_glow/flutter_glow.dart';
import 'package:get/get.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import '../../../View_Model/controller/home/home_view_model.dart';
import '../../../data/responses/status.dart';
import '../../../res/appurl/app_url.dart';
import '../../../res/route/routes_names.dart';

class HomeNowPlayingWidget extends StatelessWidget {
  final double height;
  final double width;
  const HomeNowPlayingWidget({super.key,

    required this.height,
    required this.width
  });

  @override
  Widget build(BuildContext context) {

    final homeModel=Get.find<HomeViewModel>();

    return Obx((){

      switch(homeModel.nowPlayingApiResponse.value.status)
      {

        case Status.LOADING:
          return Center(child: CircularProgressIndicator(color: Colors.white.withOpacity(0.6),));

        case  Status.ERROR:
          return  Text(homeModel.nowPlayingApiResponse.value.message.toString());

        case Status.Completed:

          final data=homeModel.nowPlayingApiResponse.value.data!.results;// getger .value->acutucal class object , .data->class ma data ma hamara model store ha .result->api ka repsonse ma ya list ha

          return MyReuseVerticalMovieWidget(data: data, height: height, width: width,scrool: false,);


        default:
          return SizedBox(height: 30,width: 30,);






      }

    });

  }
}
