


import '../../data/network/dio_network_api_services.dart';
import '../../model/home/now_playing_movie_model.dart';
import '../../model/home/trending_movies_model.dart';
import '../../res/appurl/app_url.dart';

class HomeReposity{

  final _apiServices=NetworkApiServices();


  Future<NowPlayingMoviesModel> getNowPlayingMovies()async
  {

    dynamic response=await _apiServices.getApi(AppUrl.nowPlayingMovies);
    return NowPlayingMoviesModel.fromJson(response);

  }

  Future<TrendingMoviesModel> getTrendingMovies()async
  {
    dynamic response=await _apiServices.getApi(AppUrl.trendingMovies);
    return TrendingMoviesModel.fromJson(response);

  }

  Future<TrendingMoviesModel> getTopRatedMovies()async
  {
    dynamic response=await _apiServices.getApi(AppUrl.topRatedMovies);
    return TrendingMoviesModel.fromJson(response);

  }

  Future<NowPlayingMoviesModel> getUpcomingMovies()async
  {
    dynamic response=await _apiServices.getApi(AppUrl.upComingMovies);
    return NowPlayingMoviesModel.fromJson(response);

  }











}