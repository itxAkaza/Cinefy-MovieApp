
import 'dart:async';

import 'package:cinefyy/Utiles/utiles.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../data/responses/api_Response.dart';
import '../../../model/home/trending_movies_model.dart';
import '../../../repository/genre_repository/genre_repository.dart';

class SearchViewModel extends GetxController
{


  final genreRepo=GenreRepository();
  final searchController=TextEditingController();
  final searchApiResponse=ApiResponse<TrendingMoviesModel>.loading().obs;
  final searchQuery="".obs;
  Timer? debounceTimer;

  Future<void>searchMovie(String queryText)async
  {
    searchQuery.value=queryText;

    debounceTimer?.cancel();

    searchApiResponse.value=ApiResponse.loading();


    debounceTimer=Timer(Duration(milliseconds: 500), ()async
    {

      try
      {
        TrendingMoviesModel model=await genreRepo.getSearchMovies(queryText);
        searchApiResponse.value=ApiResponse.completed(model);

      }
      catch(e)
      {
        searchApiResponse.value=ApiResponse.error(e.toString());
        Utils.toastMesseges(e.toString());
      }

    });

    
    
    
    
  }



}