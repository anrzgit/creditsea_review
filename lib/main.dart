import 'package:credit_sea/auth/view/screens/login_screen.dart';
import 'package:credit_sea/auth/view/screens/signup_screen.dart';
import 'package:credit_sea/home/home_screen.dart';
import 'package:credit_sea/providers/user_provider.dart';
import 'package:credit_sea/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.loadUserFromPrefs().then((_) {
        final authService = AuthService();
        authService.getUserData(context);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).user;
    print('User ID: ${user.id}');
    print('User token: ${user.token}');
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: user.token.isEmpty ? const LoginScreen() : const HomeScreen(),
    );
  }
}
