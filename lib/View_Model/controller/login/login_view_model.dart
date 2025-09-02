
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Utiles/utiles.dart';
import '../../../data/firebase_auth_services/firbase_auth_services.dart';
import '../../../data/firestore_database/auth_service.dart';
import '../../../model/auth/user_data_model.dart';
import '../../../res/route/routes_names.dart';
import '../user_prefernce/user_preference_view_model.dart';

class LoginViewModel extends GetxController {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController=TextEditingController();

  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();
  final nameFocus=FocusNode();

  RxBool isLoading = false.obs;
  RxBool isLoadingAnonymus = false.obs;

  final FirebaseAuthService _authService = FirebaseAuthService();
  final userPref = UserPreference();
  final fireStoreAuthService=FirestoreAuthServices();



  // Signup the user

  Future<void> signup() async
  {
    isLoading.value = true;
    try {
      final credential = await _authService.signup(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      // create the datamodel for user login checking
      final user = UserDataModel(
        id: credential.user!.uid,
        isLogin: true,
        isGuest: false,
      );

      // make it in the shared pref
      await userPref.saveUser(user);
      await fireStoreAuthService.saveUser(emailController.text.trim(), credential.user!.uid, nameController.text);

      Utils.toastMessegessuccess("Signup Successful");
      isLoading.value = false;
      Get.offAllNamed(RoutesNames.homeView);


    } catch (e)
    {
      Utils.toastMesseges(e.toString());
      isLoading.value = false;
    }


  }

  Future<void> login() async
  {
    isLoading.value = true;
    try {
      final credential = await _authService.login(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      final user = UserDataModel(
        id: credential.user!.uid,
        isLogin: true,
        isGuest: false,
      );

      await userPref.saveUser(user);
      Utils.toastMessegessuccess("Login Successful");
      isLoading.value = false;
      Get.offAllNamed(RoutesNames.homeView);

    } catch (e)
    {
      Utils.toastMesseges(e.toString());
      isLoading.value = false;
    }


  }

  Future<void> loginAsGuest() async
  {
    isLoadingAnonymus.value = true;
    try {
      final credential = await _authService.signInAnonymously();

      final user = UserDataModel(
        id: credential.user!.uid,
        isLogin: true,
        isGuest: true,
      );

      await userPref.saveUser(user);
      Utils.toastMessegessuccess("Guest Login Successful");
      isLoadingAnonymus.value = false;
      Get.offAllNamed(RoutesNames.homeView);

    } catch (e)
    {
      Utils.toastMesseges(e.toString());
      isLoadingAnonymus.value = false;
    }


  }


  void logOut()
  {
    Utils.ShowDialog("LogOut", signOut);

  }



  Future<void> signOut() async
  {
    try
    {
      await userPref.removeUser();
      await _authService.signOut();
      Utils.toastMessegessuccess("You’re out! Come back soon");
      Get.offAllNamed(RoutesNames.loginView);

    }
    catch (e)
    {
      Utils.toastMesseges(e.toString());

    }

  }




}
