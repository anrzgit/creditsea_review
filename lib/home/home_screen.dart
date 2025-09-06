import 'package:credit_sea/auth/providers/user_provider.dart';
import 'package:credit_sea/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void logout(BuildContext context) async {
    AuthService().signOut(context);
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).user;
    print(user.toString());
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
        actions: [
          TextButton.icon(
            onPressed: () => logout(context),
            icon: Icon(Icons.logout),
            label: Text("Logout"),
          ),
        ],
      ),
      body: Center(child: Text("Home Screen")),
    );
  }
}
