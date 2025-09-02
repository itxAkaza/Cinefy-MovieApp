import 'package:get/get.dart';
import 'package:cinefyy/model/auth/user_data_model.dart';

import '../../../data/firestore_database/fireStore_user_data.dart';
import '../user_prefernce/user_preference_view_model.dart';




class MyGeneralWork extends GetxController
{

  final userPref = UserPreference();
  final userSaveData = FireStoreUserDataServices();

  Rxn<UserDataModel> user = Rxn<UserDataModel>();
  RxString userName = "".obs;
  RxBool hasInternet = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadUser();
  }

  /// Loads the logged-in or guest user from SharedPreferences
  Future<void> loadUser() async {
    print("Loading user...");
    final u = await userPref.getUser();
    user.value = u;

    print("User loaded: ${u?.toJson()}"); // Debug user data
    if (u == null) {
      print("No user found in preferences");
      userName.value = "";
      return;
    }

    if (u.isGuest == false) {
      // Fetch Firestore name for non-guest users
      final name = await userSaveData.getUserName();
      userName.value = name ?? "**";
      print("Fetched user name: $name");
    } else {
      userName.value = "Our Guest"; // Explicitly set for guests
      print("User is guest");
    }

    update(); // Notify UI to rebuild
  }

  void setNoInternet() => hasInternet.value = false;
  void setInternetAvailable() => hasInternet.value = true;




}