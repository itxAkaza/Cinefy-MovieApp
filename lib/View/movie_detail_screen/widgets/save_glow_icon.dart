import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class MySaveButton extends StatelessWidget {

  final double height;
  final double width;
  final VoidCallback ontap;
  final IconData icon;
  const MySaveButton({super.key,
    required this.height,
    required this.width,
    required this.ontap,
    this.icon=Icons.bookmark_outline
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Padding(
        padding: const EdgeInsets.only(top: 8,bottom: 5),
        child: Container(
          height: height,
          width:width,
          decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              boxShadow:
              [
                BoxShadow(
                  color: Colors.white.withOpacity(0.2), // left & up
                  blurRadius: 20,
                  spreadRadius: 5,
                )
                ,]
          ),
          child: Center(
            child: Icon(icon,color: Colors.white,),
          ),
        ),
      ),
    );
  }
}