import 'package:credit_sea/home/register/personal_detail_form.dart';
import 'package:credit_sea/home/register/widgets/stepper_header.dart';
import 'package:credit_sea/auth/services/auth_services.dart';
import 'package:flutter/material.dart';

class PersonalDetailScreen extends StatefulWidget {
  const PersonalDetailScreen({super.key});

  @override
  State<PersonalDetailScreen> createState() => _PersonalDetailScreenState();
}

class _PersonalDetailScreenState extends State<PersonalDetailScreen> {
  void logout(BuildContext context) {
    AuthService().signOut(context);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => logout(context),
        child: Icon(Icons.logout),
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
          child: SafeArea(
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
                  child: PersonalDetailsForm(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
