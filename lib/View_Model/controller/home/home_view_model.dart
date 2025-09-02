

import 'package:get/get.dart';
import 'package:http/http.dart';

import '../../../Utiles/utiles.dart';
import '../../../data/responses/api_Response.dart';
import '../../../model/home/now_playing_movie_model.dart';
import '../../../model/home/trending_movies_model.dart';
import '../../../repository/home_repository/home_reposity.dart';

class HomeViewModel extends GetxController
{

  final _homeRepo=HomeReposity();
  final trendingApiResponse=ApiResponse<TrendingMoviesModel>.loading().obs;
  final nowPlayingApiResponse=ApiResponse<NowPlayingMoviesModel>.loading().obs;
  final topRatedApiResponse=ApiResponse<TrendingMoviesModel>.loading().obs;
  final upComingApiResponse=ApiResponse<NowPlayingMoviesModel>.loading().obs;



  void getHomeData()async{

    try{
      TrendingMoviesModel model=await _homeRepo.getTrendingMovies();
      trendingApiResponse.value=ApiResponse.completed(model);

      TrendingMoviesModel modeltop=await _homeRepo.getTopRatedMovies();
      topRatedApiResponse.value=ApiResponse.completed(modeltop);

      NowPlayingMoviesModel nmodel=await _homeRepo.getNowPlayingMovies();
      nowPlayingApiResponse.value=ApiResponse.completed(nmodel);

      NowPlayingMoviesModel nmodelupcoming=await _homeRepo.getUpcomingMovies();
      upComingApiResponse.value=ApiResponse.completed(nmodelupcoming);



    }
    catch(e)
    {
      trendingApiResponse.value=ApiResponse.error(e.toString());
      nowPlayingApiResponse.value=ApiResponse.error(e.toString());
      topRatedApiResponse.value=ApiResponse.error(e.toString());
      upComingApiResponse.value=ApiResponse.error(e.toString());
      Utils.toastMesseges("Error: ${e.toString()}");



    }



  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getHomeData();
  }




}