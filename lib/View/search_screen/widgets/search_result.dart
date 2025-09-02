
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cinefyy/View_Model/controller/genre/search_view_model.dart';
import 'package:shimmer/shimmer.dart';

import '../../../data/responses/status.dart';
import '../../../res/Color/app_colors.dart';
import '../../../res/appurl/app_url.dart';
import '../../../res/route/routes_names.dart';

class SearchResult extends StatelessWidget {
  double height;
  double width;
SearchResult({super.key,

  required this.height,
  required this.width
});

  final searchViewModel=Get.find<SearchViewModel>();
  @override
  Widget build(BuildContext context) {
    return Obx((){
      if(searchViewModel.searchQuery.isEmpty )
      {
        return SizedBox.shrink();
      }

      switch(searchViewModel.searchApiResponse.value.status)
      {
        case Status.LOADING:
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 8,),
                  CircularProgressIndicator(color: Colors.white.withOpacity(0.6)),
            ],
          );

        case  Status.ERROR:
          return  Text(searchViewModel.searchApiResponse.value.message.toString());

        case Status.Completed:

          final data=searchViewModel.searchApiResponse.value.data!.results;// getger .value->acutucal class object , .data->class ma data ma hamara model store ha .result->api ka repsonse ma ya list ha
          return SizedBox(
            height: height*0.4,
            child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: data!.length,
                itemBuilder:(context,index){
                  final movie=data[index];

                  return InkWell(
                    onTap: ()
                    {
                      FocusScope.of(context).unfocus();
                      searchViewModel.searchController.clear();
                      searchViewModel.searchQuery.value = '';
                      Get.toNamed(RoutesNames.movieDetailView,
                          arguments: [movie]
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Container(
                        height: height*0.06,
                        width: width-10,
                        decoration: BoxDecoration(
                            color: AppColors.homeColor3,
                            border: Border.all(
                                color: Colors.white.withAlpha(80)
                            )
                        ),
                        child: Row(
                          children: [
                            Container(
                                child:Image.network(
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
                                          height: 30,
                                          width: 65,
                                        color: Colors.white,
                                        ),
                                      ),
                                    );
                                  },
                                  errorBuilder: (context, error, stackTrace) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 2),
                                      child:  Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Shimmer.fromColors(
                                            baseColor: Colors.white.withOpacity(0.3),
                                            highlightColor: Colors.white.withOpacity(0.8),
                                            child: Container(
                                              height: 30,
                                              width: 65,
                                              color: AppColors.homeColor3,
                                            ),
                                          ),
                                          Icon(Icons.error, color: AppColors.homeColor1), // Visible on top of shimmer
                                        ],
                                      ),
                                    );
                                  },
                                )
                            ),

                            Expanded(child: Text(movie.title.toString(),style: TextStyle(color: Colors.white),))
                          ],
                        ),
                      ),
                    ),
                  );

                }),
          );
        default:
          return SizedBox(height: 30,width: 30,);


      }


    });
  }
}
