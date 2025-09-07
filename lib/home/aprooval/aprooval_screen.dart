import 'package:credit_sea/core/widgets/show_dialog.dart';
import 'package:credit_sea/home/aprooval/process_step.dart';
import 'package:credit_sea/home/provider/counter_provider.dart';
import 'package:credit_sea/home/register/widgets/stepper_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AproovalScreen extends StatefulWidget {
  const AproovalScreen({super.key});

  @override
  State<AproovalScreen> createState() => _AproovalScreenState();
}

class _AproovalScreenState extends State<AproovalScreen> {
  final steps = [
    "Application Submitted",
    "Application under Review",
    "E-KYC",
    "E-Nach",
    "E-Sign",
    "Disbursement",
  ];

  final status = 1;
  final loanId = '#CS1234567890';

  void submitForm() {
    // Navigate to the next screen or perform any action
    // For demonstration, we'll just print a message
    print("Continue button pressed");
    showDialogBox(context, "Continue button pressed");
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CounterProvider>().setCount(3);
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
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
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                StepperHeader(),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(18),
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
                  child: Column(
                    children: [
                      _AproovalSection(),
                      SizedBox(height: 16),
                      LoanProgressStepper(status: status, steps: steps),
                      SizedBox(height: 24),
                      _bottomInfoSection(),
                      SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF086AF8),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: Text(
                            "Continue",
                            style: TextStyle(fontSize: 17),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _AproovalSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
                context.read<CounterProvider>().setCount(2);
              },
              icon: Icon(Icons.arrow_back),
            ),

            Text(
              "Application Status",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text("Loan application no: $loanId", style: TextStyle(fontSize: 16)),
      ],
    );
  }

  Widget _bottomInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset('assets/images/hugeicons.png', height: 50),
        SizedBox(height: 8),
        Text(
          textAlign: TextAlign.center,
          "We\’re carefully reviewing your application to ensure everything is in order. Thank you for your patience.",
          style: TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}
