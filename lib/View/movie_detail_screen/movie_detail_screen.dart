

import 'package:cinefyy/View/movie_detail_screen/widgets/save_glow_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_glow/flutter_glow.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../View_Model/controller/movie_detail/movie_detail_model.dart';
import '../../res/Color/app_colors.dart';
import '../../res/appurl/app_url.dart';
import '../../res/route/routes_names.dart';
import '../home/Widgets/utils/glow_button.dart';


class MovieDetailScreen extends StatelessWidget {
  const MovieDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final height =MediaQuery.of(context).size.height;
    final width =MediaQuery.of(context).size.width;

    final movieControllerModel=Get.put(MovieDetailModel());

    return Scaffold(
      backgroundColor: AppColors.homeColor2,
      body: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(50),bottomRight: Radius.circular(50)),
            child: Container(
              height: height*0.6,
              width: width,
              child: Image.network(
                "${AppUrl.posterDeatilBaseUrl}${movieControllerModel.movie.posterPath}" ??  '',
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.error));
                },
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.8),
                  AppColors.homeColor3,
                  AppColors.homeColor2
                ],

              ),
            ),
          ),


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: height*0.45,),
                      //title
                      Center(
                        child: Text(
                            movieControllerModel.movie.title ?? "No Title",
                            textAlign: TextAlign.center,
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
                        mainAxisAlignment: MainAxisAlignment.center,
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
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                            maxLines: 10,
                            overflow: TextOverflow.ellipsis, //
                            movieControllerModel.movie.overview,
                            style: GoogleFonts.montserrat(
                              textStyle:  TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            )
                        ),
                      ),





                    ],
                  ),
                ),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Obx((){

                          if(movieControllerModel.savedItems.contains(movieControllerModel.movie.id.toString()))
                            {

                              return MySaveButton(height: 50, width: width*0.15, icon: Icons.bookmark_outlined,ontap: ()
                              {
                                movieControllerModel.saveMovieDetail();
                              });

                            }
                          else
                            {
                              return MySaveButton(height: 50, width: width*0.15,ontap: ()
                              {
                                movieControllerModel.saveMovieDetail();
                              });

                        }


                        }),


                        SizedBox(width: 10,),
                        MyGlowButton(height: 50, width: width*0.55, title: "Watch Trailer", ontap: (){
                          print(movieControllerModel.trailerKey.value);
                          Get.toNamed(RoutesNames.movieTrailerlView,arguments: [movieControllerModel.trailerKey.value.toString()]);
                        }),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),

          Positioned(
           top: 50,
            left: 20,
            child: InkWell(
              onTap: (){
                Get.back();
              },
              child: Padding(
                padding: const EdgeInsets.only(top: 8,bottom: 5),
                child: Container(
                  height: 40,
                  width:40,
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow:
                      [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.4), // left & up
                          blurRadius: 20,
                          spreadRadius: 5,
                        )
                        ,]
                  ),
                  child: Center(
                    child: Icon(Icons.arrow_back,color: Colors.pinkAccent,size: 25,),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

  }
}
