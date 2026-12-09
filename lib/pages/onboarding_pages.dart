
import 'package:material_ui/material_ui.dart';
import 'package:travio/pages/login_pages.dart';
//import 'package:travio/pages/second_onboarding_pages.dart';

class OnboardingPages extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingPages> createState() => _FirstOnboardingPagesState();
}

class _FirstOnboardingPagesState extends State<OnboardingPages> {

  int step = 0; // 0 = first screen, 1 = second screen, 2 = third screen

  final List<String> titles = [
    'Know the Risk Before You \n Travel',
    'Safer Route Suggestions',
    'Community Reporting',
  ];

  final List<String> subtitles =[
    'Get real-time alerts on floods, landslides, \n and road blockages along your routes.',
    'Avoid high-risk areas with intelligent \n alternative paths.',
    'Reports hazards and help \n fellow travelers stay safe.',
  ];

  //each step ko lagi image path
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
        builder: (context) => const LoginPages()
      ),
    );
  }

  // void _goToDashboard() {
  //   Navigator.pushReplacement(
  //     context,
  //     MaterialPageRoute(builder: (context) => const DashboardPages()),
  //   );
  // }

  // void _goToSecondOnboarding() {
  //   Navigator.pushReplacement(
  //     context,
  //     MaterialPageRoute(builder: (context) => const SecondOnboardingPages()),
  //   );
  // }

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
              // backbutton on step 1 rw 2 always right ma skip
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
                      onPressed:  () {
                        setState(() {
                          step --;
                        });
                      },
                     icon: const Icon(
                      Icons.arrow_back,
                      size: 18,
                      color: Color(0xFF3E2616),
                     ),
                     ),
                  )
                  // step == 1
                  // ? IconButton(
                  //   onPressed: () {
                  //     setState(() {
                  //       step = 0;
                  //     });
                  //   }, 
                  //   icon: const Icon(Icons.arrow_back, color: Color(0xFF3E2616)),
                  // )
                  : const SizedBox(width: 48),
                  TextButton(
                    onPressed: _goToLogin, 
                    child: const Text(
                      'Skip',
                      style: TextStyle(fontSize: 15, color: Color(0xFF7E6A5E)),
                    )
                  )
                ],
              ),

              const SizedBox(height: 42),

              // //box
              // Container(
              //   width: double.infinity,
              //   height: 290,
              //   decoration: BoxDecoration(
              //     color: const Color(0xFFF6F1EB),
              //     borderRadius: BorderRadius.circular(24),
              //     border: Border.all(color: const Color(0xFFE7DFD5)),
              //   ),
              // ),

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

              //heading
              Text(
                titles[step],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2B1B10),
                  height: 1.2,
                ),
              ),

              const SizedBox(height: 14),

              //subtitle
              Text(
                subtitles[step],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF7E6A5E),
                  height: 1.45,
                ),
              ),

              const Spacer(),

              //const SizedBox(height: 36),

          
              // Align(
              //   alignment: Alignment.centerRight,
              //   child: TextButton(
              //     onPressed: _goToDashboard,
              //     child: const Text(
              //       'Skip',
              //       style: TextStyle(
              //         fontSize: 15,
              //         fontWeight: FontWeight(500),
              //         color: Color(0xFF7E6A5E),
              //       ),
              //     ),
              //   ),
              // ),

              //const SizedBox(height: 52),

            //   Container(
            //     width: double.infinity,
            //     height: 290,
            //     decoration: BoxDecoration(
            //       color: const Color(0xFFF6F1EB),
            //       borderRadius: BorderRadius.circular(24),
            //       border: Border.all(
            //         color: const Color(0xFFE7DFD5),
            //         width: 1,
            //       )
            //     ),
            //   ),

            //   const SizedBox(height: 32),

            //   //heading, subtitle
            //   const Text(
            //     'Know the Risk Before You \n Travel',
            //     textAlign: TextAlign.center,
            //     style: TextStyle(
            //       fontSize: 28,
            //       fontWeight: FontWeight(700),
            //       color: Color(0xFF2B1B10),
            //       height: 1.2,
            //     ),
            //   ),

            //   const SizedBox(height: 14),

            //   const Padding(
            //     padding: EdgeInsets.symmetric(horizontal: 8),
            //     child: Text(
            //       'Get real-time alerts on floods, landslides, \n and road blockages along your route.',
            //       textAlign: TextAlign.center,
            //       style: TextStyle(
            //         fontSize: 15,
            //         fontWeight: FontWeight(400),
            //         color: Color(0xFF7E6A5E),
            //         height: 1.45,
            //       ),
            //     ),
            //   ),

            //   const SizedBox(height: 160),

            //dots indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //first
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: step == 0 ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: step == 0 ? const Color(0xFF4A2511) : const Color(0xFFE5B89B),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),

                  //second
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: step == 1 ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: step == 1 ? const Color(0xFF4A2511) 
                      : (step == 2 ? const Color(0xFFE5B89B) : const Color(0xFFDCD3C9)),
                      
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),

                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: step == 2 ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: step == 2 ? const Color(0xFF4A2511) : const Color(0xFFDCD3C9),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ],
              ),

            //   Row(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: [
            //       Container(
            //         margin: const EdgeInsets.symmetric(horizontal: 4),
            //         width: 24,
            //         height: 8,
            //         decoration: BoxDecoration(
            //           color: const Color(0xFF4A2511),
            //           borderRadius: BorderRadius.circular(999),
            //         ),
            //       ),

            //       Container(
            //         margin: const EdgeInsets.symmetric(horizontal: 4),
            //         width: 8,
            //         height: 8,
            //         decoration: BoxDecoration(
            //           color: const Color(0xFFDCD3C9),
            //           borderRadius: BorderRadius.circular(999),
            //         ),
            //       ),
                  
            //       Container(
            //         margin: const EdgeInsets.symmetric(horizontal: 4),
            //         width: 8,
            //         height: 8,
            //         decoration: BoxDecoration(
            //           color: const Color(0xFFDCD3C9),
            //           borderRadius: BorderRadius.circular(999),
            //         ),
            //       ),
            //     ],
            //   ),

            const SizedBox(height: 24),

            //next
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
                      //'Next',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(600),
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 20),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),

            //   const SizedBox(height: 24),
            //   //next button 
            //   SizedBox(
            //     width: double.infinity,
            //     height: 56,
            //     child: ElevatedButton(
            //       onPressed: _goToSecondOnboarding, 
            //       style: ElevatedButton.styleFrom(
            //         backgroundColor: Color(0xFF5C4033),
            //         elevation: 2,
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(999),
            //         ),
            //       ),
            //       child: const Row(
            //         mainAxisAlignment: MainAxisAlignment.center,
            //         children: [
            //           Text(
            //             'Next',
            //             style: TextStyle(
            //               fontSize: 16,
            //               fontWeight: FontWeight(600),
            //               color: Colors.white,
            //             ),
            //           ),
            //           SizedBox(width: 8),
            //           Icon(Icons.arrow_forward, size: 20, color: Colors.white),
            //         ],
            //       ), 
            //     ),
            //   ),
            //   const SizedBox(height: 12),
             ],
          ),
        ),
      ),
    );
  }
}
