import 'package:credit_sea/auth/services/auth_services.dart';
import 'package:credit_sea/home/offer/widget/offer_form.dart';
import 'package:credit_sea/home/register/widgets/stepper_header.dart';
import 'package:flutter/material.dart';

class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key});

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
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
                  child: OfferForm(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
