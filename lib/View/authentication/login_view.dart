
import 'package:cinefyy/View/authentication/widget/my_textform_field.dart';
import 'package:cinefyy/res/Color/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../Utiles/utiles.dart';
import '../../View_Model/controller/login/login_view_model.dart';
import '../../res/components/My_button.dart';
import '../../res/route/routes_names.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final loginVM=Get.put(LoginViewModel());
  final formKey=GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    final height =MediaQuery.of(context).size.height;
    final width =MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.loginColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          
              SizedBox(height: height*0.1,),
          
              Text(
                  "Welcome \nBack",
                  textAlign: TextAlign.start,
                  style: GoogleFonts.oswald(
                    textStyle: TextStyle(
                      color: Colors.black,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  )
              ),
              Text(
                  "Precious :)",
                  textAlign: TextAlign.start,
                  style: GoogleFonts.oswald(
                    textStyle: TextStyle(
                      color: AppColors.ButtonColor,
                      fontSize: 23,
                      // fontWeight: FontWeight.bold,
                    ),
                  )
              ),
              SizedBox(height: height*0.1,),
          
              Form(
                key: formKey,
                child: Column(
                  children: [
          
          
          
                    MyTextformField(
                        PreIcon: Icons.email_outlined,
                        hintText: "Enter Email",
                        Controller: loginVM.emailController,
                        focusNode: loginVM.emailFocus,
                        validator: (value){
                          if(value!.isEmpty){
                            return "Enter Email";
                          }
                          else if(!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)){
                            return "Invalid Email";
                          }
                          return null;
          
                        },
                      onSubmission: (value){
                        Utils.fieldFocousChange(context,loginVM.emailFocus , loginVM.passwordFocus);
                      },
          
                    ),
          
          
                    SizedBox(height: 13,),
                    MyTextformField(
                      PreIcon: Icons.lock,
                      hintText: "Enter password",
                      Controller: loginVM.passwordController,
                      focusNode: loginVM.passwordFocus,
                      validator:  (value){
                        if(value!.isEmpty){
                          return "Enter Password";
                        }
                        return null;
          
                      },
                      obscure: true,
          
                    ),
          
          
          
                  ],
                ),
              ),
          
              SizedBox(height: height*0.1,),
          
              Obx((){
                return MyButton(
                    height: height*0.075,
                    weidth: width*0.8,
                    text: "Login",isloading: loginVM.isLoading.value, ontap: (){
                  if(formKey.currentState!.validate())//
                  {
                    loginVM.login();
          
          
                  }
          
                });
              }),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 2,
                    width: width*0.28,
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.centerLeft,
                        colors: [
                          AppColors.ButtonColor.withAlpha(80),
                          Colors.transparent,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 5,),
                  Text("or Sign In as Guest"),
                  SizedBox(width: 5,),
                  Container(
                    height: 2,
                    width: width*0.28,
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.centerRight,
                        colors: [
                          AppColors.ButtonColor.withAlpha(80),
                          Colors.transparent,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Obx((){
                return MyButton(
                  height: height*0.075,
                    weidth: width*0.8,
                    text: "Login As Guest",isloading: loginVM.isLoadingAnonymus.value,buttonColor: AppColors.loginColor,textColor: AppColors.ButtonColor, ontap: (){//


                        loginVM.loginAsGuest();

          
                });
              }),
              SizedBox(height: height*0.1,),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have account ?",
                    style: TextStyle(color: Color(0xff3A3A3A), fontSize: 15),
                  ),
                  TextButton(
                      onPressed: () =>Get.offAllNamed(RoutesNames.signUpView),
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                            color: AppColors.ButtonColor,
                            fontSize: 15,
                            fontWeight: FontWeight.bold),
                      )),
                ],
              ),
          
          
          
            ],
          ),
        ),
      ),
    );
  }
}
