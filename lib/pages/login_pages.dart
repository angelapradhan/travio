import 'package:material_ui/material_ui.dart';
import 'package:travio/pages/dashboard_pages.dart';
import 'package:travio/pages/register_pages.dart';

class LoginPages extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPages> createState() => _LoginPagesState();
}

class _LoginPagesState extends State<LoginPages> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool isTraveler = true; //true = Traveler, false = Admin
  bool obscurePassword = true;
  bool keepSignedIn = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void goToDashboard() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardPages()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),

              // 1.logo badge + small green bot indicator at bottom-right
              Center(
                child: SizedBox(
                  width: 96,
                  height: 96,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 92,
                        height: 92,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFF3E7DE),
                        ),
                      ),
                      Container(
                        width: 68,
                        height: 68,
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x143E2616),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      // Positioned(
                      //   right: 12,
                      //   bottom: 12,
                      //   child: Container(
                      //     width: 18,
                      //     height: 18,
                      //     decoration: BoxDecoration(
                      //       color: const Color(0xFF18A974),
                      //       shape: BoxShape.circle,
                      //       border: Border.all(color: Colors.white, width: 3),
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              //title subtitle
              const Text(
                'Welcome Back to Travio',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2B1B10),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Sign in to access your safe travel corridor and \n area alerts.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF7E6A5E),
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 24),

              //traveler / admin pill switcher
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2ECE6),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isTraveler = true;
                          });
                        },
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: isTraveler
                                ? const Color(0xFF4A2511)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.explore_outlined,
                                size: 18,
                                color: isTraveler
                                    ? Colors.white
                                    : const Color(0xFF4A3B32),
                              ),

                              const SizedBox(width: 8),
                              Text(
                                'Traveler',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight(600),
                                  color: isTraveler
                                      ? Colors.white
                                      : const Color(0xFF4A3B32),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isTraveler = false;
                          });
                        },
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: !isTraveler
                                ? const Color(0xFF4A2511)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.admin_panel_settings_outlined,
                                size: 18,
                                color: !isTraveler
                                    ? Colors.white
                                    : const Color(0xFF4A3B32),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Admin',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight(600),
                                  color: !isTraveler
                                      ? Colors.white
                                      : const Color(0xFF4A3B32),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // email address
              const Text(
                'Email Address',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight(500),
                  color: Color(0xFF3E2616),
                ),
              ),

              const SizedBox(height: 8),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'name@gmail.com',
                  hintStyle: const TextStyle(color: Color(0xFFB3A79E)),
                  prefixIcon: const Icon(
                    Icons.mail_outline,
                    color: Color(0xFF9C8E84),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFEDE5DC)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFF4A2511)),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              //password field
              const Text(
                'Password',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight(500),
                  color: Color(0xFF3E2616),
                ),
              ),

              const SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: obscurePassword,
                decoration: InputDecoration(
                  hintText: '*******',
                  hintStyle: const TextStyle(color: Color(0xFFB3A79E)),
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                    color: Color(0xFF9C8E84),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
                    icon: Icon(
                      obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: const Color(0xFF9C8E84),
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFEDE5DC)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFF4A2511)),
                  ),
                ),
              ),

              const SizedBox(height: 2),

              //forgot password?
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(fontSize: 13, color: Color(0xFF8C7A6E)),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              //keep me signed in checkbox
              Row(
                children: [
                  SizedBox(
                    width: 22,
                    height: 22,
                    child: Checkbox(
                      value: keepSignedIn,
                      activeColor: const Color(0xFF4A2511),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      onChanged: (value) {
                        setState(() {
                          keepSignedIn = value ?? false;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 10),

                  const Text(
                    'Keep me signed in',
                    style: TextStyle(fontSize: 14, color: Color(0xFF6F5E53)),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              //sign in button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: goToDashboard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A2511),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sign In To Travio',
                        style: TextStyle(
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

              const SizedBox(height: 28),

              //or divider
              const Row(
                children: [
                  Expanded(
                    child: Divider(color: Color(0xFFE7DFD5)),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 14),
                    child: Text(
                      'OR',
                      style: TextStyle(
                        fontSize: 12,
                        letterSpacing: 1.2,
                        color: Color(0xFF9C8E84),
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Color(0xFFE7DFD5))),
                ],
              ),

              const SizedBox(height: 24),

              // don't have an account yet? register
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account yet? ",
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6F5E53),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => const RegisterPages()),
                      );
                    },
                    child: const Text(
                      'Register',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight(600),
                        color: Color(0xFF4A2511),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
