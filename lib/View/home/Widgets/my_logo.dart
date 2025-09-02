import 'package:flutter/material.dart';
import 'package:flutter_glow/flutter_glow.dart';

import '../../../res/assets/image_assets.dart';

class MyLogo extends StatelessWidget {
  final double height;
  final double width;

  const MyLogo({super.key,
    this.height=50,
    this.width=50

  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: GlowContainer(
          height:height ,
          width: width,
          glowColor: Colors.pinkAccent,
          spreadRadius:0.5,
          blurRadius: 30,
          child: Container(
            decoration: BoxDecoration(
                color: Colors.transparent,
                image: DecorationImage(
                  image: AssetImage(ImageAssets.cinefyLogo2),
                  fit: BoxFit.cover,
                )
            ),
          ),

        ),
      ),
    );
  }
}
