import 'package:material_ui/material_ui.dart';
import 'package:travio/pages/login_pages.dart';

class RegisterPages extends StatefulWidget {
  const RegisterPages({super.key});

  @override
  State<RegisterPages> createState() => _RegisterPagesState();
}

class _RegisterPagesState extends State<RegisterPages> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool obscurePassword = true;
  bool agreeTerms = false;
  String selectedCountryCode = '+977';

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPages()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // top bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF5EFEA),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        size: 20,
                        color: Color(0xFF2B1B10),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5EFEA),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 22,
                          height: 22,
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Image.asset(
                            'assets/images/logo.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'TRAVIO',
                          style: TextStyle(
                            fontFamily: 'PlusJakartaSans Bold',
                            fontSize: 12,
                            letterSpacing: 1.0,
                            color: Color(0xFF3E2616),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // title rw subtitle
              const Text(
                'Create Account',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans Bold',
                  fontSize: 28,
                  color: Color(0xFF2B1B10),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Join the safe travel network and stay alerted anywhere on the road.',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans Regular',
                  fontSize: 14,
                  color: Color(0xFF7E6A5E),
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 22),

              // form card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0A3E2616),
                      blurRadius: 16,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // full name
                    const Text(
                      'Full Name',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans SemiBold',
                        fontSize: 14,
                        color: Color(0xFF3E2616),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _fullNameController,
                      keyboardType: TextInputType.name,
                      style: const TextStyle(
                        fontFamily: 'PlusJakartaSans Regular',
                      ),
                      decoration: InputDecoration(
                        hintText: 'Enter full name',
                        hintStyle: const TextStyle(
                          fontFamily: 'PlusJakartaSans Regular',
                          color: Color(0xFFB3A79E),
                        ),
                        prefixIcon: const Icon(
                          Icons.person_outline,
                          color: Color(0xFF9C8E84),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF6F3F0),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Color(0xFF4A2511)),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // email address
                    const Text(
                      'Email Address',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans SemiBold',
                        fontSize: 14,
                        color: Color(0xFF3E2616),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(
                        fontFamily: 'PlusJakartaSans Regular',
                      ),
                      decoration: InputDecoration(
                        hintText: 'name@gmail.com',
                        hintStyle: const TextStyle(
                          fontFamily: 'PlusJakartaSans Regular',
                          color: Color(0xFFB3A79E),
                        ),
                        prefixIcon: const Icon(
                          Icons.mail_outline,
                          color: Color(0xFF9C8E84),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF6F3F0),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Color(0xFF4A2511)),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // mobile number
                    const Text(
                      'Mobile Number',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans SemiBold',
                        fontSize: 14,
                        color: Color(0xFF3E2616),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          height: 54,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF6F3F0),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: selectedCountryCode,
                              icon: const Icon(
                                Icons.keyboard_arrow_down,
                                size: 18,
                                color: Color(0xFF6F5E53),
                              ),
                              style: const TextStyle(
                                fontFamily: 'PlusJakartaSans SemiBold',
                                fontSize: 14,
                                color: Color(0xFF6F5E53),
                              ),
                              items: const ['+977', '+91', '+1', '+44']
                                  .map(
                                    (code) => DropdownMenuItem<String>(
                                      value: code,
                                      child: Text(code),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() {
                                    selectedCountryCode = value;
                                  });
                                }
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _mobileController,
                            keyboardType: TextInputType.phone,
                            style: const TextStyle(
                              fontFamily: 'PlusJakartaSans Regular',
                            ),
                            decoration: InputDecoration(
                              hintText: '98637373737',
                              hintStyle: const TextStyle(
                                fontFamily: 'PlusJakartaSans Regular',
                                color: Color(0xFFB3A79E),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF6F3F0),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(
                                  color: Color(0xFF4A2511),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // create password
                    const Text(
                      'Create Password',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans SemiBold',
                        fontSize: 14,
                        color: Color(0xFF3E2616),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _passwordController,
                      obscureText: obscurePassword,
                      style: const TextStyle(
                        fontFamily: 'PlusJakartaSans Regular',
                      ),
                      decoration: InputDecoration(
                        hintText: '••••••••••••',
                        hintStyle: const TextStyle(
                          fontFamily: 'PlusJakartaSans Regular',
                          color: Color(0xFFB3A79E),
                        ),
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
                        fillColor: const Color(0xFFF6F3F0),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Color(0xFF4A2511)),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // terms & privacy checkbox
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 22,
                          height: 22,
                          child: Checkbox(
                            value: agreeTerms,
                            activeColor: const Color(0xFF4A2511),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            onChanged: (value) {
                              setState(() {
                                agreeTerms = value ?? false;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                fontFamily: 'PlusJakartaSans Regular',
                                fontSize: 13,
                                color: Color(0xFF6F5E53),
                                height: 1.4,
                              ),
                              children: [
                                TextSpan(text: "I agree to Travio's "),
                                TextSpan(
                                  text: 'Terms of Service',
                                  style: TextStyle(
                                    fontFamily: 'PlusJakartaSans SemiBold',
                                    color: Color(0xFF3E2616),
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                TextSpan(text: ' and '),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: TextStyle(
                                    fontFamily: 'PlusJakartaSans SemiBold',
                                    color: Color(0xFF3E2616),
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                TextSpan(text: '.'),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // account button
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: goToLogin,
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
                              'Create Account',
                              style: TextStyle(
                                fontFamily: 'PlusJakartaSans SemiBold',
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // or divider
              const Row(
                children: [
                  Expanded(child: Divider(color: Color(0xFFE7DFD5))),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    child: Text(
                      'OR',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans Regular',
                        fontSize: 12,
                        letterSpacing: 1.2,
                        color: Color(0xFF9C8E84),
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Color(0xFFE7DFD5))),
                ],
              ),

              const SizedBox(height: 20),

              // already have a Travio account? log in
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have a Travio account? ',
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans Regular',
                      fontSize: 14,
                      color: Color(0xFF6F5E53),
                    ),
                  ),
                  GestureDetector(
                    onTap: goToLogin,
                    child: const Text(
                      'Log In',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans SemiBold',
                        fontSize: 14,
                        color: Color(0xFF4A2511),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}