import 'package:flutter/material.dart';
import 'pages/login.dart';
import 'pages/register_page.dart';
import 'pages/admin.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/login",
      routes: {
        "/login": (context) => const LoginPage(),
        "/register": (context) => const RegisterPage(),
        "/admin": (context) => const AdminPage(),
        "/home": (context) => const HomePage(),
      },
  

    );
  }
}
