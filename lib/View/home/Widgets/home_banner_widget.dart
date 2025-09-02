import 'package:carousel_slider/carousel_slider.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../View_Model/controller/home/home_view_model.dart';
import '../../../data/responses/status.dart';
import '../../../model/detail/single_movie_model.dart';
import '../../../res/appurl/app_url.dart';
import '../../../res/route/routes_names.dart';

class HomeBannerWidget extends StatelessWidget {

  final double height;
  final double width;

  const HomeBannerWidget({super.key,
   this.height=230,
   this.width=230

  });


  @override
  Widget build(BuildContext context) {

    final homeModel=Get.find<HomeViewModel>();

    return Obx((){

      switch(homeModel.trendingApiResponse.value.status)
      {

        case Status.LOADING:
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                Shimmer.fromColors(
                  baseColor: Colors.white.withOpacity(0.3), // Semi-transparent white
                  highlightColor: Colors.white.withOpacity(0.8), // Brighter semi-transparent white
                  child: Container(
                    height:height,
                    width: width*0.85,
                    color: Colors.white,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 12,bottom: 14),
                  child: Shimmer.fromColors(
                    baseColor: Colors.white.withOpacity(0.3), // Semi-transparent white
                    highlightColor: Colors.white.withOpacity(0.8),
                    child: Container(
                      height: 17,
                      width: width*0.5,
                      color: Colors.white.withAlpha(80),
                    )
                  ),
                )

              ],
            ),
          );

        case  Status.ERROR:
          return  Text(homeModel.trendingApiResponse.value.message.toString());

        case Status.Completed:

          final data=homeModel.trendingApiResponse.value.data!.results;// getger .value->acutucal class object , .data->class ma data ma hamara model store ha .result->api ka repsonse ma ya list ha

          return CarouselSlider.builder(
              itemCount: data!.length,
              itemBuilder: (context,realIndex,index){

                final movie=data[realIndex];

                return GestureDetector(
                  onTap: () {

                   Get.toNamed(RoutesNames.movieDetailView,
                   arguments: [Movie.fromResults(movie)]
                   );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          "${AppUrl.posterBaseUrl}${movie.backdropPath}" ??  '',
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 2),
                              child: Shimmer.fromColors(
                                baseColor: Colors.white.withOpacity(0.3), // Semi-transparent white
                                highlightColor: Colors.white.withOpacity(0.8), // Brighter semi-transparent white
                                child: Container(
                                  height:height,
                                  width: width*0.85,
                                  color: Colors.white,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(child: Icon(Icons.error));
                          },
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 16,
                          left: 16,
                          right: 16,
                          child: Text(
                            movie.title ?? "No Title",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(blurRadius: 4, color: Colors.black),
                              ],
                            ),
                          ),
                        ),

                      ],
                    ),
                  ),
                );


              },
              options: CarouselOptions(
                height: height,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.85,
              ),

          );


        default:
          return SizedBox(height: 30,width: 30,);




      }

    });
  }
}
