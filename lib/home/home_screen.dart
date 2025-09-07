import 'package:credit_sea/home/email_form_screen.dart';
import 'package:credit_sea/home/pan_card_form_screen.dart';
import 'package:credit_sea/home/personal_detail_form_Screen.dart';
import 'package:credit_sea/home/widgets/stepper_header.dart';
import 'package:credit_sea/services/auth_services.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void logout(BuildContext context) {
    AuthService().signOut(context);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),
      body: Container(
        // decoration: BoxDecoration(
        //   gradient: LinearGradient(
        //     begin: Alignment.topCenter,
        //     end: Alignment.bottomCenter,
        //     colors: [Color(0xFF086AF8), Color(0xFF00C6FF)],
        //   ),
        // ),
        height: height,
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              StepperHeader(),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors
                      .white, // make sure there's a bg color so shadow shows
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 0,
                      blurRadius: 8,
                      offset: Offset(0, -4), // Upward shadow
                    ),
                  ],
                ),
                child: PanCardFormScreen(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
