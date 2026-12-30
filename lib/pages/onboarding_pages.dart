import 'package:material_ui/material_ui.dart';
import 'package:travio/pages/login_pages.dart';

class OnboardingPages extends StatefulWidget {
  const OnboardingPages({super.key});

  @override
  State<OnboardingPages> createState() => _OnboardingPagesState();
}

class _OnboardingPagesState extends State<OnboardingPages> {
  int step = 0; // 0 = first screen, 1 = second screen, 2 = third screen

  final List<String> titles = [
    'Know the Risk Before You \n Travel',
    'Safer Route Suggestions',
    'Community Reporting',
  ];

  final List<String> subtitles = [
    'Get real-time alerts on floods, landslides, \n and road blockages along your routes.',
    'Avoid high-risk areas with intelligent \n alternative paths.',
    'Reports hazards and help \n fellow travelers stay safe.',
  ];

  String getStepImage() {
    if (step == 0) {
      return 'assets/images/first_onboarding.png';
    } else if (step == 1) {
      return 'assets/images/second_onboarding.png';
    } else {
      return 'assets/images/third_onboarding.png';
    }
  }

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPages(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastStep = step == 2;

    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              // Back button on step 1 & 2, always right ma Skip
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  step > 0
                      ? Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: Color(0xFFF3ECE4),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: () {
                              setState(() {
                                step--;
                              });
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                              size: 18,
                              color: Color(0xFF3E2616),
                            ),
                          ),
                        )
                      : const SizedBox(width: 48),
                  TextButton(
                    onPressed: _goToLogin,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans SemiBold',
                        fontSize: 15,
                        color: Color(0xFF7E6A5E),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 42),

              SizedBox(
                width: double.infinity,
                height: 340,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    getStepImage(),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // Heading
              Text(
                titles[step],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'PlusJakartaSans Bold',
                  fontSize: 28,
                  color: Color(0xFF2B1B10),
                  height: 1.2,
                ),
              ),

              const SizedBox(height: 14),

              // Subtitle
              Text(
                subtitles[step],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'PlusJakartaSans Regular',
                  fontSize: 15,
                  color: Color(0xFF7E6A5E),
                  height: 1.45,
                ),
              ),

              const Spacer(),

              // Dots indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: step == 0 ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: step == 0
                          ? const Color(0xFF4A2511)
                          : const Color(0xFFE5B89B),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: step == 1 ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: step == 1
                          ? const Color(0xFF4A2511)
                          : (step == 2
                              ? const Color(0xFFE5B89B)
                              : const Color(0xFFDCD3C9)),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: step == 2 ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: step == 2
                          ? const Color(0xFF4A2511)
                          : const Color(0xFFDCD3C9),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Next / Get Started button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (step < 2) {
                      setState(() {
                        step++;
                      });
                    } else {
                      _goToLogin();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A2511),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isLastStep ? 'Get Started' : 'Next',
                        style: const TextStyle(
                          fontFamily: 'PlusJakartaSans SemiBold',
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, size: 20),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}