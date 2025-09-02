


import 'package:cinefyy/Utiles/utiles.dart';
import 'package:cinefyy/model/auth/user_data_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../View/home/Widgets/utils/genre_id_map.dart';
import '../../../data/firestore_database/fireStore_user_data.dart';
import '../../../model/detail/single_movie_model.dart';
import '../../../repository/deatil_repositry/detail_repositry.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../res/appurl/app_url.dart';
import '../user_prefernce/user_preference_view_model.dart';

class MovieDetailModel extends GetxController
{
  final _repo = DetailRepository();
  RxString trailerKey = ''.obs;
  late List<String> genreName;
  final genreMap=GenreIdMap();
  late var movie;

  final movieSave=FireStoreUserDataServices();
  final userPref = UserPreference();
  UserDataModel Userauth =UserDataModel();
  RxList savedItems=[].obs;


  @override
  void onInit()
  {
    super.onInit();
     movie = Get.arguments[0] ;
    fetchTrailer(movie.id);
    getGenreNames(movie.genreIds);
    getUser();
  }

  void getUser()async
  {
    Userauth=await userPref.getUser();
  }

  Future<void> fetchTrailer(int movieId) async
  {
    final key = await _repo.getTrailerKey(movieId);
    trailerKey.value = key ?? '';
    print(trailerKey.value);
  }

  void getGenreNames(List<int> ids)
  {

    genreName=genreMap.getGenereNames(ids);

  }

  void saveMovieDetail()async
  {
    if(Userauth.isGuest==true)
    {
      Utils.toastMesseges("Login First to Save");
      return;

    }
    if(savedItems.contains(movie.id.toString()))
    {
      Utils.toastMesseges("Already Saved !!");
      return;

    }
    savedItems.add(movie.id.toString());

    String url="${AppUrl.posterDeatilBaseUrl}${movie.backdropPath}";
    String title=movie.title;
    String movieId=movie.id.toString();
    String vote=movie.voteAverage.toStringAsFixed(1);
    try
    {
      await movieSave.storeMovie(url,title,movieId,vote);
      Utils.toastMessegessuccess("Saved");
    }
    catch(e)
    {
      Utils.toastMesseges(e.toString());

    }


  }





}
