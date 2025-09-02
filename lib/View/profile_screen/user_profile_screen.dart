import 'dart:ffi';

import 'package:cinefyy/View/home/Widgets/utils/my_text.dart';
import 'package:cinefyy/View_Model/controller/user_profile/user_profile_view_model.dart';
import 'package:cinefyy/data/responses/status.dart';
import 'package:cinefyy/res/Color/app_colors.dart';
import 'package:cinefyy/res/route/routes_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height =MediaQuery.of(context).size.height;
    final width =MediaQuery.of(context).size.width;
    final userProfileVM=Get.put(UserProfileViewModel());

    return Scaffold(
      backgroundColor: AppColors.homeColor2,
      body: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(50),bottomRight:Radius.circular(50) ),
            child: Container(
              height: height*0.4,
              width: width,
              decoration: BoxDecoration(
                color: AppColors.homeColor1
              ),
             child:Column(
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 SizedBox(height: height*0.1,),
                 Icon(Icons.person,size: height*0.2,color: Colors.white,),

                 Obx((){
                   switch(userProfileVM.statusUser.value){
                     case Status.LOADING:
                       return CircularProgressIndicator(color: Colors.white.withOpacity(0.6),);

                     case Status.Completed:
                       return   userProfileVM.isGuest==true
                           ?
                       Mytext(title: "Guest User")
                           :
                       Obx((){
                         switch(userProfileVM.status.value){
                           case Status.LOADING:
                             return CircularProgressIndicator(color: Colors.white,);
                           case Status.ERROR:
                             return Text("Something went wrong");
                           case Status.Completed:
                             return Column(
                               children: [
                                 Mytext(title: "Name: ${userProfileVM.userName.value}"),
                                 Text(
                                     "email: ${userProfileVM.userEmail}",
                                     maxLines: 1,
                                     style: GoogleFonts.montserrat(
                                       textStyle:  TextStyle(
                                         color: Colors.white.withAlpha(80),
                                         fontSize: 15,
                                       ),
                                     )
                                 ),
                               ],
                             );



                         }

                       });

                     default:
                       return SizedBox();

                   }
                 })

               ],
             )
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                 "Favorite: ",
                  style: GoogleFonts.oswald(
                    textStyle:  TextStyle(
                      color: Colors.white,
                      fontSize: 26,

                    ),
                  )
              ),
            ),
          ),

          Obx((){
            switch(userProfileVM.statusUser.value){
              case Status.LOADING:
                return CircularProgressIndicator(color: Colors.white.withOpacity(0.6),);

              case Status.Completed:
                return    userProfileVM.isGuest==true?

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Please Login first to save movies!!!",
                      style: TextStyle(color: Colors.white),
                    ),
                    TextButton(onPressed: (){
                      Get.toNamed(RoutesNames.loginView);

                    },
                      child: Text("Login",style: TextStyle(color: Colors.purpleAccent.withOpacity(0.5),fontSize: 19)),)
                  ],
                )

                    :
                Obx((){
                  if(userProfileVM.userMovies.isEmpty)
                  {
                    return Text("No data",style: TextStyle(color: Colors.white),);
                  }

                  return Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                        itemCount: userProfileVM.userMovies.length,
                        itemBuilder: (context,index)
                        {
                          final movie=userProfileVM.userMovies[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                            child: Slidable(
                              key: ValueKey(movie["movieId"].toString()),
                                endActionPane: ActionPane(
                                    extentRatio: 0.25,
                                    motion: DrawerMotion(),
                                    children: [
                                      SlidableAction(
                                          onPressed: (_){
                                            userProfileVM.deleteDocument(movie["movieId"].toString());
                                          },

                                        backgroundColor: Colors.redAccent,
                                        foregroundColor: Colors.white,
                                        icon: Icons.delete,

                                      ),

                                    ]
                                ),
                                child: Container(
                                    height: height*0.15,
                                    width: width-20,
                                    padding: EdgeInsets.only(left: 10),
                                    decoration: BoxDecoration(
                                        color: AppColors.homeColor1,
                                        borderRadius: BorderRadius.circular(13)
                                    ),
                                    child:Row(
                                      children: [

                                        ClipRRect(
                                          borderRadius:BorderRadius.circular(13),
                                          child: SizedBox(
                                            height:height*0.1,
                                            width: width*0.3,
                                            child: Image.network(
                                              movie["url"],
                                              fit: BoxFit.cover,
                                              loadingBuilder: (context, child, loadingProgress) {
                                                if (loadingProgress == null) return child;
                                                return const Center(child: CircularProgressIndicator());
                                              },
                                              errorBuilder: (context, error, stackTrace) {
                                                return Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 2),
                                                  child: Container(
                                                      color: AppColors.homeColor3,
                                                      child:  Center(child: Icon(Icons.error,color: Colors.white.withAlpha(80),),)),
                                                );
                                              },
                                            ),
                                          ),
                                        ),

                                        Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.only(left: 10),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(movie["title"].toString(),style: TextStyle(color: Colors.white),),

                                                SizedBox(height: 3,),
                                                Row(
                                                  children: [
                                                    Text(movie["vote"].toString(),style: TextStyle(color: Colors.white),),
                                                    SizedBox(width: 4,),
                                                    RatingBarIndicator(
                                                      rating: (double.tryParse(movie["vote"])??2) /2, // Convert 10 → 5 stars
                                                      itemBuilder: (context, index) => Icon(
                                                        Icons.star,
                                                        color: Colors.amber,
                                                      ),
                                                      itemCount: 5,
                                                      itemSize: 20.0,
                                                      direction: Axis.horizontal,
                                                    ),
                                                  ],
                                                )

                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    )
                                )
                            ),
                          );
                        }
                    ),
                  );
                });


              default:
                return SizedBox();

            }
          })



        ],
      ),
    );
  }
}
