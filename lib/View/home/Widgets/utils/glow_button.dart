import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyGlowButton extends StatelessWidget {

  final double height;
  final double width;
  final String title;
  final VoidCallback ontap;
  const MyGlowButton({super.key,
    required this.height,
    required this.width,
    required this.title,
    required this.ontap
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
              color: Colors.pinkAccent,
              borderRadius: BorderRadius.circular(20),
              boxShadow:
              [
                BoxShadow(
                  color: Colors.pinkAccent.withOpacity(0.6), // left & up
                  blurRadius: 20,
                  spreadRadius: 5,
                )
                ,]
          ),
          child: Center(
            child: Text(
                title,
                style: GoogleFonts.oswald(
                  textStyle:  TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                )
            ),
          ),
        ),
      ),
    );
  }
}
