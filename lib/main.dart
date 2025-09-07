import 'package:credit_sea/auth/view/screens/login_screen.dart';
import 'package:credit_sea/auth/view/screens/signup_screen.dart';
import 'package:credit_sea/core/theme/theme.dart';
import 'package:credit_sea/home/personal_deatil_screen.dart';
import 'package:credit_sea/auth/providers/user_provider.dart';
import 'package:credit_sea/home/provider/counter_provider.dart';
import 'package:credit_sea/auth/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => CounterProvider()),
      ],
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
    // print("User token in main.dart: ${user.token}");

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppTheme.lightThemeMode,
      home: user.token.isEmpty
          ? const LoginScreen()
          : const PersonalDetailScreen(),
    );
  }
}
