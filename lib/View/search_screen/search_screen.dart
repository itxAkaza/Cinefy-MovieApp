import 'package:cinefyy/View/search_screen/widgets/actiion_view.dart';
import 'package:cinefyy/View/search_screen/widgets/anime_view.dart';
import 'package:cinefyy/View/search_screen/widgets/fantasy.dart';
import 'package:cinefyy/View/search_screen/widgets/horror.dart';
import 'package:cinefyy/View/search_screen/widgets/romance.dart';
import 'package:cinefyy/View/search_screen/widgets/science_fiction.dart';
import 'package:cinefyy/View/search_screen/widgets/search_result.dart';
import 'package:cinefyy/View_Model/controller/genre/movie_genre_view_model%5D.dart';
import 'package:cinefyy/View_Model/controller/genre/search_view_model.dart';
import 'package:cinefyy/res/Color/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/responses/status.dart';
import '../../res/appurl/app_url.dart';
import '../../res/route/routes_names.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {


  final homegenreController=Get.put(MovieGenreViewModel());
  final searchViewModel=Get.put(SearchViewModel());

  @override
  Widget build(BuildContext context) {
    final height =MediaQuery.of(context).size.height;
    final width =MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 6, // Number of tabs
      child: InkWell(
        onTap:(){
             FocusScope.of(context).unfocus();
          if (!FocusScope.of(context).hasPrimaryFocus &&
              searchViewModel.searchQuery.value.isNotEmpty) {
            searchViewModel.searchController.clear();
            searchViewModel.searchQuery.value = '';
          }

        },
        child: Scaffold(
          backgroundColor: AppColors.homeColor2,
          body:Stack(
            children: [
              Column(
                children: [
                  SizedBox(height: height*0.15,),
                  Container(
                    height: height*0.07,
                    decoration: BoxDecoration(
                        color: AppColors.homeColor1,
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: TabBar(
                      isScrollable: true,
                      padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                      indicator: BoxDecoration(
                        color: Colors.white.withAlpha(80),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      dividerColor: Colors.transparent,
                      labelColor: Colors.pinkAccent,
                      tabAlignment: TabAlignment.start,
                      unselectedLabelColor: Colors.white,
                      labelStyle: TextStyle(fontWeight: FontWeight.bold),
                      unselectedLabelStyle: TextStyle(fontWeight: FontWeight.normal),
                      tabs: [
                        Tab(child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                          child: Text('Action'),
                        )),

                        Tab(child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Text('Anime'),
                        )),

                        Tab(child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Text('Romance'),
                        )),

                        Tab(child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          child: Text('Science Fiction'),
                        )),

                        Tab(child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Text('Horror'),
                        )),

                        Tab(child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Text('Fantasy'),
                        )),

                      ],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        ActionViewWidget(height: height*0.22, width: width-20),
                        AnimeViewWidget(height: height*0.22, width: width-20),
                        RomanceViewWidget(height: height*0.22, width: width-20),
                        ScienceFictionViewWidget(height: height*0.22, width: width-20),
                        HorrorViewWidget(height: height*0.22, width: width-20),
                        FantasyViewWidget(height: height*0.22, width: width-20),

                      ],
                    ),
                  ),
                ],
              ),
              Positioned(
                top:50,
                left: 16,
                right: 16,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: searchViewModel.searchController,
                      onChanged: searchViewModel.searchMovie,
                      decoration: InputDecoration(
                        hintText: "Type Your Fvt Movie",
                          prefixIcon: Icon(Icons.search,color: Colors.white.withOpacity(0.5),),
                          hintStyle: TextStyle(color: Colors.white.withAlpha(80)),
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Colors.white.withOpacity(0.2),
                                  width: 2
                              ),
                              borderRadius: BorderRadius.circular(15)

                          ),

                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color(0xffc8c9e4),
                                  width: 2
                              ),
                              borderRadius: BorderRadius.circular(15)
                          ),
                          fillColor: Colors.white.withOpacity(0.2),
                          filled: true

                      ),

                      style: TextStyle(color: Colors.white),


                    ),
                    SearchResult(height: height, width: width)

                  ],
                ),
              ),

            ],
          )
        ),
      ),
    );
  }
}
