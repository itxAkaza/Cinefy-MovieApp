import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Mytext extends StatelessWidget {
  final String title;
  final double size;
  const Mytext({super.key,

    required this.title,
    this.size=20

  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Text(title,
        style: GoogleFonts.poppins(
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: size,
              fontWeight: FontWeight.w500
            )
        ),
      ),
    );
  }
}
