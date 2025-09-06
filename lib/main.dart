import 'package:credit_sea/auth/view/screens/create_password_screen.dart';
import 'package:credit_sea/auth/view/screens/login_screen.dart';
import 'package:credit_sea/auth/view/screens/opt_verificaion_screen.dart';
import 'package:credit_sea/auth/view/screens/signup_screen.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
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
      home: const SignUpScreen(),
    );
  }
}
