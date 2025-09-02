import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../res/appurl/app_url.dart';
import '../../../../res/route/routes_names.dart';
import 'package:cached_network_image/cached_network_image.dart';

class MyReuseImageContainer extends StatelessWidget {

  final   data;
  final double height;
  final double width;
  const MyReuseImageContainer({super.key,
   required this.data,
    required this.height,
    required this.width
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height+2,

      child: ListView.builder(
          itemCount: data!.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context,index){

            final movie=data[index];

            return InkWell(
              onTap: (){
                Get.toNamed(RoutesNames.movieDetailView,
                    arguments: [movie]
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7,vertical: 5),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    height: height,
                    width: width,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: Colors.white.withAlpha(50)
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(80),
                          offset: Offset(-4, -4), // left & up
                          blurRadius: 6,
                          spreadRadius: 1,
                        ),
                        // Bottom shadow
                        BoxShadow(
                          color: Colors.black,
                          offset: Offset(0, 4), // straight down
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Image.network(
                      "${AppUrl.subPosterBaseUrl}${movie.posterPath}" ??  '',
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
                              width: width,
                              color: Colors.white,
                            ),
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
            );

          }
      ),


    );
  }
}
