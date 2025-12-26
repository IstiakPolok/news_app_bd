import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_view.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    // Navigate to HomeView after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(() => const HomeView());
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Icon
            const Icon(Icons.newspaper, size: 100, color: Colors.redAccent)
                .animate()
                .fade(duration: 600.ms)
                .scale(
                  delay: 200.ms,
                  duration: 600.ms,
                  curve: Curves.easeOutBack,
                ),

            const SizedBox(height: 20),

            // Animated Text
            Text(
                  'Bangladesh News',
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                )
                .animate()
                .fadeIn(delay: 400.ms, duration: 800.ms)
                .slideY(
                  begin: 0.3,
                  end: 0,
                  delay: 400.ms,
                  curve: Curves.easeOut,
                ),

            const SizedBox(height: 10),

            Text(
              'Stay Updated, Stay Ahead',
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[600]),
            ).animate().fadeIn(delay: 800.ms, duration: 800.ms),
          ],
        ),
      ),
    );
  }
}
