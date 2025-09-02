import 'package:cinefyy/View/home/Widgets/utils/my_reuse_image_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../View_Model/controller/home/home_view_model.dart';
import '../../../data/responses/status.dart';
import '../../../res/appurl/app_url.dart';

class HomeUpcomingWidget extends StatelessWidget {
  final double height;
  final double width;
  const HomeUpcomingWidget({super.key,

    required this.height,
    required this.width
  });

  @override
  Widget build(BuildContext context) {
    final homeModel=Get.find<HomeViewModel>();

    return Obx((){

      switch(homeModel.upComingApiResponse.value.status)
      {

        case Status.LOADING:
          return SizedBox(
            height: height,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context,index){
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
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
                }
            ),
          );

        case  Status.ERROR:
          return  Text(homeModel.upComingApiResponse.value.message.toString());

        case Status.Completed:

          final data=homeModel.upComingApiResponse.value.data!.results;// getger .value->acutucal class object , .data->class ma data ma hamara model store ha .result->api ka repsonse ma ya list ha

          return MyReuseImageContainer(data: data, height: height, width: width, );


        default:
          return SizedBox(height: 30,width: 30,);






      }

    });

  }
}
