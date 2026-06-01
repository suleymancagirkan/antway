import 'package:antway/screens/home.dart';
import 'package:antway/screens/auth/signin.dart';
import 'package:antway/screens/login.dart';
import 'package:antway/screens/welcome.dart';
import 'package:antway/services/ProfileService.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Firebase'i başlat
  try {
    await Firebase.initializeApp();
  } catch (e) {
    print("Firebase başlatılamadı: \$e");
  }
  
  // Türkçe tarih formatlarını başlat
  await initializeDateFormatting('tr_TR', null);

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarContrastEnforced: false,
      systemStatusBarContrastEnforced: false,
    ),
  );
  runApp(
    ChangeNotifierProvider(
      create: (context) => ProfileService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Antway',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      ),
      // Uygulama WelcomePage (Splash) ile başlar
      home: const WelcomePage(isLoggedIn: false),
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
