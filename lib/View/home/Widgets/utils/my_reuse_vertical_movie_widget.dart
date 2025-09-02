
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../res/appurl/app_url.dart';
import '../../../../res/route/routes_names.dart';
import 'genre_id_map.dart';
import 'glow_button.dart';

class MyReuseVerticalMovieWidget extends StatelessWidget {

  final data;
  final double width;
  final double height;
  final bool scrool;

  const MyReuseVerticalMovieWidget({super.key,
    required this.data,
    required this.height,
    required this.width,
    this.scrool=true
  });

  @override
  Widget build(BuildContext context) {
    final genreMap=GenreIdMap();

    return ListView.builder(
        physics:scrool? null : NeverScrollableScrollPhysics(), // prevent double scroll
        shrinkWrap: scrool ? false : true,
        itemCount: data!.length,
        itemBuilder: (context,index){
          final movie=data[index];
          final genreNames = genreMap.getGenereNames(movie.genreIds as List<int>);
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7,vertical: 5),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Column(
                children: [
                  Container(

                      height: height,
                      width: width,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child:Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                child:  Image.network(
                                  "${AppUrl.subPosterBaseUrl}${movie.posterPath}" ??  '',
                                  fit: BoxFit.cover,
                                  loadingBuilder: (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return Shimmer.fromColors(
                                      baseColor: Colors.white.withOpacity(0.3), // Semi-transparent white
                                      highlightColor: Colors.white.withOpacity(0.8), // Brighter semi-transparent white
                                      child: Container(
                                        height:height/1.5,
                                        width: width/3,
                                        color: Colors.white,
                                      ),
                                    );
                                  },
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Center(child: Icon(Icons.error));
                                  },
                                ),
                              ),
                            ),
                          ),

                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal:3,vertical: 5 ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      movie.title.toString(),
                                      maxLines: 2,
                                      style: GoogleFonts.oswald(
                                        textStyle:  TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,

                                        ),
                                      )
                                  ),
                                  SizedBox(height: height*0.05,),
                                  RatingBarIndicator(
                                    rating: movie.voteAverage!.toDouble()/2, // Convert 10 → 5 stars
                                    itemBuilder: (context, index) => Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                    ),
                                    itemCount: 5,
                                    itemSize: 20.0,
                                    direction: Axis.horizontal,
                                  ),
                                  SizedBox(height: height*0.05,),
                                  Text(
                                      genreNames.join(","),
                                      maxLines: 1,
                                      style: GoogleFonts.montserrat(
                                        textStyle:  TextStyle(
                                          color: Colors.white.withAlpha(200),
                                          fontSize: 10,
                                        ),
                                      )
                                  ),

                                  SizedBox(height: 8,),
                                  Flexible(
                                    child: MyGlowButton(height: height/3.7, width:  width/3, title: "Watch Detail",

                                      ontap: (){
                                        Get.toNamed(RoutesNames.movieDetailView,
                                            arguments: [movie]
                                        );
                                      },
                                    ),
                                  )






                                ],
                              ),
                            ),
                          )
                        ],
                      )

                  ),
                  Container(
                    height: 2,
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.transparent,
                          Colors.white.withAlpha(80),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  )

                ],
              ),
            ),
          );

        }
    );
  }
}
