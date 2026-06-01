import 'package:antway/screens/auth/signin.dart';
import 'package:antway/screens/auth/signup.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [

          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF003a8c),
                  Color(0xFF2196F3),
                  Color(0xFFF0F4FF), // Beyaza değil hafif mavimsi geçiş
                  Color(0xFFF0F4FF),
                ],
                stops: [0.0, 0.38, 0.62, 1.0],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.07),
              child: Column(
                children: [
                  SizedBox(height: size.height * 0.04),

                  // Logo
                  Image.asset(
                    "assets/images/textwhite.png",
                    width: size.width * 0.42,
                  ),

                  // Astro görseli
                  Expanded(
                    flex: 3,
                    child: Center(
                      child: Image.asset(
                        "assets/images/astro.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  // Alt yazı + butonlar
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start, // Sola hizalı — daha modern
                    children: [
                      Text(
                        "Define your way,",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                        ),
                      ),
                      Text(
                        "Design your future.",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                        ),
                      ),

                      SizedBox(height: size.height * 0.012),

                      // Küçük açıklama metni
                      Text(
                        "Lojistik ve rotalamada yeni nesil deneyim.",
                        style: GoogleFonts.poppins(
                          color: Colors.black45,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                      SizedBox(height: size.height * 0.032),

                      _buildButton(
                        text: "Get Started",
                        bgColor: Colors.black,
                        textColor: Colors.white,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignUpPage(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 10),

                      _buildButton(
                        text: "I already have an account",
                        bgColor: Colors.black.withOpacity(0.06),
                        textColor: Colors.black87,
                        isNoSplash: true,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignInPage(),
                            ),
                          );
                        },
                      ),

                      SizedBox(height: size.height * 0.025),

                      Center(
                        child: Text(
                          "By continuing you agree to our Terms & Privacy Policy",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            color: Colors.grey[400],
                            fontSize: 10.5,
                          ),
                        ),
                      ),

                      SizedBox(height: size.height * 0.02),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required String text,
    required Color bgColor,
    required Color textColor,
    required VoidCallback onPressed,
    bool isNoSplash = false,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: textColor,
        elevation: 0,
        splashFactory: isNoSplash ? NoSplash.splashFactory : null,
        minimumSize: const Size(double.infinity, 54),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: textColor,
        ),
      ),
    );
  }
}