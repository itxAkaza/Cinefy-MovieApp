
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../View_Model/controller/movie_detail/movie_detail_model.dart';
import '../../View_Model/controller/tariler/trailer_view_model.dart';
import '../../res/Color/app_colors.dart';
import '../home/Widgets/utils/my_text.dart';


class MovieTrailerScreen extends StatelessWidget {
  const MovieTrailerScreen({super.key});


  @override
  Widget build(BuildContext context) {

    final movieControllerModel=Get.find<MovieDetailModel>();
    final trailerViewModel=Get.put(TrailerViewModel());
    final height =MediaQuery.of(context).size.height;
    final width =MediaQuery.of(context).size.width;



    return Scaffold(
      backgroundColor: AppColors.homeColor2,
      appBar: AppBar(
        title: Mytext(title: "Trailer"),
        backgroundColor: AppColors.homeColor2,
        centerTitle: true,
        iconTheme: IconThemeData(
            color: Colors.white.withOpacity(0.5)
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5,vertical: 5),
        child: SingleChildScrollView(
          child: Column(
            children: [

           Obx((){

             if(trailerViewModel.hasTrailer.value==true)
               {
                 return YoutubePlayer(
                   controller: trailerViewModel.controller!,
                   showVideoProgressIndicator: true,
                   progressColors: ProgressBarColors(
                       backgroundColor: Colors.grey.withAlpha(80),
                       playedColor: Colors.pinkAccent
                   ),
                 );
               }
             else
               {
                 return Container(
                   height: height*0.2,
                   width: width,
                   decoration: BoxDecoration(
                     color: AppColors.homeColor1,
                     borderRadius: BorderRadius.circular(8),
                     border: Border.symmetric(
                       vertical: BorderSide(color: Colors.white)
                     )
                   ),
                   child: Center(
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Text("Sorry No Trailer Available",style: TextStyle(color: Colors.white),),
                         SizedBox(width: 8,),
                         Icon(Icons.error_outline_outlined,color: Colors.white,)
                       ],
                     ),
                   ),
                 );

               }


           }),




              SizedBox(height: 4,),
              Padding(
                padding: const EdgeInsets.only(left: 30,top: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                        movieControllerModel.movie.title ?? "No Title",
                        style: GoogleFonts.oswald(
                          textStyle: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(blurRadius: 4, color: Colors.black),
                            ],
                          ),
                        )
                    ),
                    SizedBox(height: 5,),
                    //genre
                    Text(
                        textAlign: TextAlign.center,
                        "${movieControllerModel.movie.releaseDate} | ${movieControllerModel.genreName.join(",")}",
                        style: GoogleFonts.montserrat(
                          textStyle:  TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        )
                    ),
                    SizedBox(height: 8,),
                    //rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          movieControllerModel.movie.voteAverage.toStringAsFixed(1),
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20
                          ),

                        ),
                        SizedBox(width: 7,),
                        RatingBarIndicator(
                          rating: movieControllerModel.movie.voteAverage!.toDouble()/2, // Convert 10 → 5 stars
                          itemBuilder: (context, index) => Icon(
                            Icons.star,
                            color: Colors.amber,
                          ),
                          itemCount: 5,
                          itemSize: 20.0,
                          direction: Axis.horizontal,
                        ),
                      ],
                    ),
                    SizedBox(height: 8,),
                    //context
                    Text(
                        movieControllerModel.movie.overview,
                        style: GoogleFonts.montserrat(
                          textStyle:  TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        )
                    ),





                  ],
                ),
              )



            ],
          ),
        ),
      ),
    );
  }
}





















