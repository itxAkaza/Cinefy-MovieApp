
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';



class TrailerViewModel extends GetxController
{

 YoutubePlayerController ?controller;
 final hasTrailer=false.obs;


  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    String id=Get.arguments[0] as String;
    print(id+"Id recived");

    if(id.isNotEmpty){
      hasTrailer.value=true;
      controller=YoutubePlayerController(
        initialVideoId: id,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
        ),

      );

    }
    else{
      print("empty id");
      hasTrailer.value=false;
    }

  }

}