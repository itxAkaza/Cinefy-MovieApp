import 'package:cinefyy/View/authentication/widget/my_textform_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Utiles/utiles.dart';
import '../../View_Model/controller/login/login_view_model.dart';
import '../../res/Color/app_colors.dart';
import '../../res/components/My_button.dart';
import '../../res/route/routes_names.dart';


class SignUpView extends StatelessWidget {
   SignUpView({super.key});

  final loginVM=Get.put(LoginViewModel());
  final formKey=GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final height =MediaQuery.of(context).size.height;
    final width =MediaQuery.of(context).size.width;

    return  Scaffold(
      backgroundColor: AppColors.signupColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: height*0.1,),

              Text(
                  "Create \nAccount",
                  textAlign: TextAlign.start,
                  style: GoogleFonts.oswald(
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  )
              ),

              SizedBox(height: height*0.1,),

              Form(
                key: formKey,
                child: Column(
                  children: [



                    MyTextformField(
                      PreIcon: Icons.person,
                      hintText: "Enter Name",
                      Controller: loginVM.nameController,
                      focusNode: loginVM.nameFocus,
                      onSubmission: (value){
                        Utils.fieldFocousChange(context,loginVM.nameFocus , loginVM.emailFocus);
                      },
                      validator:  (value){
                        if(value!.isEmpty){
                          return "Enter Name";
                        }
                        return null;

                      },
                      isSignup: true,

                    ),
                    SizedBox(height: 13,),
                    MyTextformField(
                      isSignup: true,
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
                      isSignup: true,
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
                    text: "Sign Up",isloading: loginVM.isLoading.value,buttonColor: AppColors.loginColor,textColor: Color(0xff3A3A3A), ontap: (){
                  if(formKey.currentState!.validate())//
                      {

                        loginVM.signup();


                  }

                });
              }),
              SizedBox(height: height*0.1,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have Account? ?",
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                  TextButton(
                      onPressed: () =>Get.offAllNamed(RoutesNames.loginView),
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                            color: Colors.white,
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
