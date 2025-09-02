

import 'package:flutter/material.dart';

import '../Color/app_colors.dart';
import 'My_button.dart';

class InternetException extends StatelessWidget {

  final VoidCallback onTap;
  const InternetException({super.key,
  required this.onTap
  });

  @override
  Widget build(BuildContext context) {

    final height=MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
           SizedBox(height: height * 0.25,),
          Center(child: Icon(Icons.cloud_off_outlined,color: AppColors.redColor,size: 90,)),
          Text("No Internet.\nSomething went wrong\nPLease Check your Internet and try again ",textAlign: TextAlign.center,),
          SizedBox(height: height * 0.05,),
          MyButton(text: "Retry", ontap: onTap)
        ],
      ),
    );
  }
}
