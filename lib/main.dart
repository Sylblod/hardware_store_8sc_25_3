//import 'package:hardware_store_8sc_25_3/screens/home_page.dart';
import 'package:flutter/material.dart';
import 'package:hardware_store_8sc_25_3/screens/login_screen.dart';// Update with your actual package name
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginScreen(),
    );
  }
}

