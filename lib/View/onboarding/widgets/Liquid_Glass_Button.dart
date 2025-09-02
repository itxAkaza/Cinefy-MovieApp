import 'dart:ui';
import 'package:flutter/material.dart';

class LiquidGlassButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const LiquidGlassButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),

        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),

          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
              ),

            ),

            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),

            ),
          ),
        ),
      ),
    );
  }
}
