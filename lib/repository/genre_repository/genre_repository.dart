


import '../../data/network/dio_network_api_services.dart';
import '../../model/home/now_playing_movie_model.dart';
import '../../model/home/trending_movies_model.dart';
import '../../res/appurl/app_url.dart';

class GenreRepository{

  final _apiServices=NetworkApiServices();



  Future<TrendingMoviesModel> getGenreMovies(int genreId)async
  {
    dynamic response=await _apiServices.getApi(AppUrl.categoryMovies(genreId));
    return TrendingMoviesModel.fromJson(response);

  }


  Future<TrendingMoviesModel> getSearchMovies(String query)async
  {
    dynamic response=await _apiServices.getApi(AppUrl.searchMovies(query));
    return TrendingMoviesModel.fromJson(response);

  }












}