import 'package:chatapp/HomePage.dart';
import 'package:chatapp/loginPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color(0xFFF5F7FA),
              Color(0xFFE8EAF6),
              Color(0xFFD1C4E9),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // App Logo/Icon with Animation
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF667eea),
                          Color(0xFF764ba2),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF667eea).withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(
                      FontAwesomeIcons.userPlus,
                      size: 60,
                      color: Colors.white,
                    ),
                  )
                      .animate(onPlay: (controller) => controller.repeat())
                      .shimmer(duration: 2000.ms)
                      .shake(hz: 2, curve: Curves.easeInOutCubic)
                      .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 1000.ms),
                  
                  const SizedBox(height: 30),
                  
                  // Welcome Text
                  Text(
                    'Create Account',
                    style: GoogleFonts.poppins(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF667eea),
                      letterSpacing: 1.2,
                    ),
                  ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.3, end: 0),
                  
                  const SizedBox(height: 10),
                  
                  Text(
                    'Join us today!',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Color(0xFF2D3142),
                      fontWeight: FontWeight.w400,
                    ),
                  ).animate().fadeIn(duration: 600.ms, delay: 200.ms).slideY(begin: -0.3, end: 0),
                  
                  const SizedBox(height: 40),
                  
                  // Card Container
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF667eea).withOpacity(0.2),
                          blurRadius: 30,
                          offset: const Offset(0, 15),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Username Field
                        _buildTextField(
                          controller: _usernameController,
                          hintText: 'Username',
                          icon: FontAwesomeIcons.user,
                          isPassword: false,
                        ).animate().fadeIn(duration: 600.ms, delay: 400.ms).slideX(begin: -0.3, end: 0),
                        
                        const SizedBox(height: 20),
                        
                        // Email Field
                        _buildTextField(
                          controller: _emailController,
                          hintText: 'Email',
                          icon: FontAwesomeIcons.envelope,
                          isPassword: false,
                        ).animate().fadeIn(duration: 600.ms, delay: 500.ms).slideX(begin: -0.3, end: 0),
                        
                        const SizedBox(height: 20),
                        
                        // Password Field
                        _buildTextField(
                          controller: _passwordController,
                          hintText: 'Password',
                          icon: FontAwesomeIcons.lock,
                          isPassword: true,
                          obscureText: _obscurePassword,
                          onToggleVisibility: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ).animate().fadeIn(duration: 600.ms, delay: 600.ms).slideX(begin: -0.3, end: 0),
                        
                        const SizedBox(height: 20),
                        
                        // Confirm Password Field
                        _buildTextField(
                          controller: _confirmPasswordController,
                          hintText: 'Confirm Password',
                          icon: FontAwesomeIcons.lock,
                          isPassword: true,
                          obscureText: _obscureConfirmPassword,
                          onToggleVisibility: () {
                            setState(() {
                              _obscureConfirmPassword = !_obscureConfirmPassword;
                            });
                          },
                        ).animate().fadeIn(duration: 600.ms, delay: 700.ms).slideX(begin: -0.3, end: 0),
                        
                        const SizedBox(height: 30),
                        
                        // Register Button
                        _buildRegisterButton().animate().fadeIn(duration: 600.ms, delay: 800.ms).scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),
                        
                        const SizedBox(height: 20),
                        
                        // Login Text
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have an account? ",
                              style: GoogleFonts.poppins(
                                color: Color(0xFF2D3142),
                                fontSize: 14,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const LoginPage()),
                                );
                              },
                              child: Text(
                                'Login',
                                style: GoogleFonts.poppins(
                                  color: Color(0xFF667eea),
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ).animate().fadeIn(duration: 600.ms, delay: 900.ms),
                      ],
                    ),
                  ).animate().fadeIn(duration: 800.ms, delay: 300.ms).scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),
                  
                  const SizedBox(height: 30),
                  
                  // Social Login Section
                  Text(
                    'Or sign up with',
                    style: GoogleFonts.poppins(
                      color: Color(0xFF2D3142),
                      fontSize: 14,
                    ),
                  ).animate().fadeIn(duration: 600.ms, delay: 1000.ms),
                  
                  const SizedBox(height: 20),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSocialButton(FontAwesomeIcons.google, 0),
                      const SizedBox(width: 20),
                      _buildSocialButton(FontAwesomeIcons.facebook, 100),
                      const SizedBox(width: 20),
                      _buildSocialButton(FontAwesomeIcons.apple, 200),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    required bool isPassword,
    bool? obscureText,
    VoidCallback? onToggleVisibility,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Color(0xFFF5F7FA),
        border: Border.all(
          color: Color(0xFF667eea).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword && (obscureText ?? true),
        style: GoogleFonts.poppins(
          color: Color(0xFF2D3142),
          fontSize: 16,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.poppins(
            color: Colors.grey[400],
            fontSize: 14,
          ),
          prefixIcon: Icon(icon, color: Color(0xFF667eea), size: 20),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    (obscureText ?? true) ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye,
                    color: Color(0xFF667eea),
                    size: 18,
                  ),
                  onPressed: onToggleVisibility,
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),
      ),
    );
  }

  Widget _buildRegisterButton() {
    return InkWell(
      onTap: () async {
        setState(() {
          _isLoading = true;
        });
        
        // Simulate registration delay
        await Future.delayed(const Duration(milliseconds: 800));
        
        setState(() {
          _isLoading = false;
        });
        
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Homepage()),
        );
      },
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
            ],
          ),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF667eea).withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Center(
          child: _isLoading
              ? const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : Text(
                  'Sign Up',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
        ),
      ),
    ).animate(onPlay: (controller) => controller.repeat())
      .shimmer(duration: 2000.ms, color: Colors.white.withOpacity(0.3));
  }

  Widget _buildSocialButton(IconData icon, int delay) {
    return Container(
      height: 56,
      width: 56,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFF667eea).withOpacity(0.1),
        border: Border.all(
          color: Color(0xFF667eea).withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Icon(
        icon,
        color: Color(0xFF667eea),
        size: 22,
      ),
    ).animate().fadeIn(duration: 600.ms, delay: Duration(milliseconds: 1100 + delay))
      .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1));
  }
}