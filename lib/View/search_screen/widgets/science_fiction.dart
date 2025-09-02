
import 'package:cinefyy/View/home/Widgets/utils/my_reuse_vertical_movie_widget.dart';
import 'package:cinefyy/View_Model/controller/genre/movie_genre_view_model%5D.dart';
import 'package:flutter/material.dart';
import 'package:flutter_glow/flutter_glow.dart';
import 'package:get/get.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../View_Model/controller/home/home_view_model.dart';
import '../../../data/responses/status.dart';
import '../../../res/appurl/app_url.dart';
import '../../../res/route/routes_names.dart';

class ScienceFictionViewWidget extends StatelessWidget {
  final double height;
  final double width;
  const ScienceFictionViewWidget({super.key,

    required this.height,
    required this.width
  });

  @override
  Widget build(BuildContext context) {

    final genreModel=Get.find<MovieGenreViewModel>();

    return Obx((){

      switch(genreModel.scienceFictionApiResponse.value.status)
      {

        case Status.LOADING:
          return Center(child: CircularProgressIndicator());

        case  Status.ERROR:
          return  Text(genreModel.scienceFictionApiResponse.value.message.toString());

        case Status.Completed:

          final data=genreModel.scienceFictionApiResponse.value.data!.results;// getger .value->acutucal class object , .data->class ma data ma hamara model store ha .result->api ka repsonse ma ya list ha

          return MyReuseVerticalMovieWidget(data: data, height: height, width: width);


        default:
          return SizedBox(height: 30,width: 30,);






      }

    });

  }
}
