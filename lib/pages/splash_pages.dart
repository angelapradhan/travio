import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:travio/pages/onboarding_pages.dart';

class SplashPages extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashPages> createState() => _SplashPagesState();
}

class _SplashPagesState extends State<SplashPages> {
  //navigation ko timer
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingPages(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.center,

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 190,
                      height: 190,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 170,
                            height: 170,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFA67C42)
                                  .withValues(alpha: 0.06),
                            ),
                          ),

                          Container(
                            width: 126,
                            height: 126,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFA67C42)
                                  .withValues(alpha: 0.11),
                            ),
                          ),
                          Container(
                            width: 88,
                            height: 88,
                            decoration: BoxDecoration(
                              color: const Color(0xFF3E2616),
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x263E2616),
                                  blurRadius: 18,
                                  offset: Offset(0, 8),
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: Container(
                              width: 54,
                              height: 54,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Image.asset(
                                'assets/images/logo.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    //logo name
                    // const SizedBox(height: 12),
                    const Text(
                      'Travio',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight(700),
                        color: Color(0xFF43271A),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Safe Travel & Area Alerts',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight(600),
                        color: Color(0xFF7E5541),
                        letterSpacing: 1.6,
                      ),
                    ),
                  ],
                ),
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: const LinearProgressIndicator(
                          minHeight: 5,
                          backgroundColor: Color(0xFFE6E0DA),
                          valueColor: AlwaysStoppedAnimation(
                            Color(0xFF4A2511),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 14),
                      const Text(
                        'Getting roads ready...',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight(500),
                          color: Color(0xFF6F4E3E),
                        ),
                      ),
                      
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
