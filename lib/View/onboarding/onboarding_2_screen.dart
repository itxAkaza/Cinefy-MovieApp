import 'package:flutter/material.dart';
import 'package:flutter_glow/flutter_glow.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../res/assets/image_assets.dart';

class Onboarding2Screen extends StatelessWidget {
  const Onboarding2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.of(context).size.height;

    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(ImageAssets.disney),
              fit: BoxFit.cover
          )
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [

            SizedBox(height: height*0.1,),

            Flexible(
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: GlowContainer(
                  glowColor: Colors.black,
                  blurRadius: 50,
                  child: Text("Save What You Love",
                    style: GoogleFonts.bebasNeue(
                        textStyle: TextStyle(
                            color: Colors.white,
                            fontSize: 40
                        )
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: height*0.5,),

            Flexible(
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: GlowContainer(
                  glowColor: Colors.black,
                  blurRadius: 100,
                  child: Text("Bookmark your favorite movies \nand watch them anytime, anywhere",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.teko(
                        textStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                        )
                    ),
                  ),
                ),
              ),
            ),



          ],
        ),
      ),
    );
  }
}
