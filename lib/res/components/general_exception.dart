


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Color/app_colors.dart';
import 'My_button.dart';

class GeneralException extends StatefulWidget {
  const GeneralException({super.key});

  @override
  State<GeneralException> createState() => _GeneralExceptionState();
}

class _GeneralExceptionState extends State<GeneralException> {


  @override
  Widget build(BuildContext context) {

    final height=MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: height * 0.25,),
          Center(child: Icon(Icons.error_rounded,color: AppColors.redColor,size: 90,)),
          Text("Something went wrong\nPLease try again ",textAlign: TextAlign.center,),
          SizedBox(height: height * 0.05,),
          MyButton(text: "Retry", ontap: (){})
        ],
      ),
    );
  }
}
