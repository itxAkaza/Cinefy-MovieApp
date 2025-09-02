
import 'package:cinefyy/repository/genre_repository/genre_repository.dart';
import 'package:get/get.dart';

import '../../../Utiles/utiles.dart';
import '../../../data/responses/api_Response.dart';
import '../../../model/home/trending_movies_model.dart';

class MovieGenreViewModel extends GetxController
{

  final genreRepo=GenreRepository();

  final actionApiResponse=ApiResponse<TrendingMoviesModel>.loading().obs;
  final animeApiResponse=ApiResponse<TrendingMoviesModel>.loading().obs;
  final romanceApiResponse=ApiResponse<TrendingMoviesModel>.loading().obs;
  final scienceFictionApiResponse=ApiResponse<TrendingMoviesModel>.loading().obs;
  final horrorApiResponse=ApiResponse<TrendingMoviesModel>.loading().obs;
  final fantasyApiResponse=ApiResponse<TrendingMoviesModel>.loading().obs;


  void getGenreData()async{

    try{
      TrendingMoviesModel model=await genreRepo.getGenreMovies(28);
      actionApiResponse.value=ApiResponse.completed(model);

      TrendingMoviesModel modell=await genreRepo.getGenreMovies(16);
      animeApiResponse.value=ApiResponse.completed(modell);

      TrendingMoviesModel modelll=await genreRepo.getGenreMovies(10749);
      romanceApiResponse.value=ApiResponse.completed(modelll);

      TrendingMoviesModel modellll=await genreRepo.getGenreMovies(878);
      scienceFictionApiResponse.value=ApiResponse.completed(modellll);

      TrendingMoviesModel modellllll=await genreRepo.getGenreMovies(27);
      horrorApiResponse.value=ApiResponse.completed(modellllll);

      TrendingMoviesModel modelllllll=await genreRepo.getGenreMovies(14);
      fantasyApiResponse.value=ApiResponse.completed(modelllllll);
      



    }
    catch(e)
    {
      actionApiResponse.value=ApiResponse.error(e.toString());
      animeApiResponse.value=ApiResponse.error(e.toString());
      romanceApiResponse.value=ApiResponse.error(e.toString());
      scienceFictionApiResponse.value=ApiResponse.error(e.toString());
      fantasyApiResponse.value=ApiResponse.error(e.toString());
      horrorApiResponse.value=ApiResponse.error(e.toString());

      Utils.toastMesseges("Error: ${e.toString()}");



    }



  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getGenreData();

  }





}