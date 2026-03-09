import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:nebula_app/screens/login_screen.dart';
import 'package:nebula_app/screens/signup_screen.dart';
import 'package:nebula_app/screens/splash_screen.dart';
import 'package:nebula_app/screens/dashboard_screen.dart';

void main() async {
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyCFt6Yq0F7rkLLr5I1TdgxzIXf865980r8",
      authDomain: "nebula-app-10102.firebaseapp.com",
      projectId: "nebula-app-10102",
      storageBucket: "nebula-app-10102.appspot.com",
      messagingSenderId: "806628610463",
      appId: "1:806628610463:web:9d3d205968349c5af12daa",
    ),
  );
  runApp(NebulaApp());
}

class NebulaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Nebula App",
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/signup': (context) => SignupScreen(),
        '/dashboard': (context) => DashboardScreen(),
      },
    );
  }
}