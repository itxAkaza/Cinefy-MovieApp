


import 'package:cinefyy/Utiles/utiles.dart';
import 'package:cinefyy/data/responses/status.dart';
import 'package:cinefyy/model/auth/user_data_model.dart';
import 'package:get/get.dart';
import '../../../data/firestore_database/fireStore_user_data.dart';
import '../user_prefernce/user_preference_view_model.dart';

class UserProfileViewModel extends GetxController
{

  Rxn<UserDataModel> user = Rxn<UserDataModel>();
  RxString userName = "".obs;
   String ?userId;
   String ? userEmail;
   bool isGuest=false;
   final status=Status.LOADING.obs;
  final statusUser=Status.LOADING.obs;

  final userSaveData=FireStoreUserDataServices();
  final userPref = UserPreference();
  RxList<Map<String, dynamic>> userMovies = <Map<String, dynamic>>[].obs;


  Future<void> loadUserData()async
  {

    try
        {
          final name = await userSaveData.getUserName();
          userName.value = name ?? "**";
          userId= userSaveData.userId;
          userEmail=userSaveData.useremail;
          status.value=Status.Completed;

        }
    catch(e)
    {
      Utils.toastMesseges(e.toString());
      status.value=Status.ERROR;

    }


  }

  Future<void> deleteDocument(String id)async
  {
    try
        {
          await userSaveData.delDocument(id);

        }
    catch(e)
    {
      Utils.toastMesseges(e.toString());

    }

  }



  Future<void> loadUser() async {
    final u = await userPref.getUser();
    user.value = u;
    isGuest=u.isGuest==true;
    statusUser.value=Status.Completed;
    if(!isGuest==true)
      {
        getUserMovies();
        loadUserData();

      }
  }




  void getUserMovies()
  {
    try
    {
       userSaveData.getUserdata().listen((movies) {
        userMovies.assignAll(movies);
      });

    }
    catch(e)
    {
      Utils.toastMesseges(e.toString());
    }

  }





  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    loadUser();

  }




}