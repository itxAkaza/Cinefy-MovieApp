import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../Color/app_colors.dart';

class MyButton extends StatelessWidget {
  final String text;
  final VoidCallback ontap;
  final bool isloading;
  final Color textColor;
  final Color buttonColor;
  final double height;
  final double weidth;

  const MyButton({super.key,
    required this.text,
    required this.ontap,
    this.isloading=false,
    this.height=55,
    this.weidth=200,
    this.textColor=Colors.white,
    this.buttonColor=AppColors.ButtonColor

  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: GestureDetector(
        onTap: ontap,
        child: Center(
          child: Container(
            height: height,
            width: weidth,
            decoration: BoxDecoration(
              color:buttonColor ,
              border: Border.all(
                color: Colors.grey
              )
              ,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3), // Shadow color
                  spreadRadius: 4, // How much the shadow spreads
                  blurRadius: 14, // Softness of the shadow
                  offset: Offset(4, 4), // Changes position of shadow (X, Y)
                ),
              ],
            ),
            child: Center(
              child:  isloading ?
              SpinKitFoldingCube(
                size: 24,
                duration: const Duration(seconds: 2),
                itemBuilder: (context,index){
                  final colors=[Colors.green,Colors.pink,Colors.purple];
                  final color=colors[index%colors.length];
                  return DecoratedBox(decoration: BoxDecoration(
                      color: color
                  ));
                },

              )   :  Text(text,
                style: TextStyle(color: textColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                ),

              ),
            ),
          ),
        ),
      ),
    );
  }
}
