import 'package:antway/screens/home.dart';
import 'package:antway/screens/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key, required bool isLoggedIn});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  void _checkAuthAndNavigate() {
    // 2.5 saniye logo gösterimi yap
    Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        // Firebase Auth'un mevcut kullanıcısını doğrudan kontrol et
        // Bu, oturumun kalıcı (persistent) olmasını sağlar.
        final user = FirebaseAuth.instance.currentUser;
        
        if (user != null) {
          // Kullanıcı varsa ana sayfaya git
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
          );
        } else {
          // Kullanıcı yoksa giriş sayfasına git
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF003a8c),
              Color(0xFF2196F3),
              Colors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/textwhite.png",
                width: MediaQuery.of(context).size.width * 0.5,
              ),
              const SizedBox(height: 20),
              const SizedBox(
                width: 40,
                child: LinearProgressIndicator(
                  backgroundColor: Colors.transparent,
                  color: Colors.white70,
                  minHeight: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
