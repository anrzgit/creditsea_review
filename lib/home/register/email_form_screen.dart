import 'dart:async';

import 'package:credit_sea/core/functions/navigate.dart';
import 'package:credit_sea/core/widgets/show_dialog.dart';
import 'package:credit_sea/home/pancard_card_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class EmailFormScreen extends StatefulWidget {
  const EmailFormScreen({super.key});

  @override
  State<EmailFormScreen> createState() => _EmailFormScreenState();
}

class _EmailFormScreenState extends State<EmailFormScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();

  final _otp = '0000';

  int seconds = 59; // initial countdown
  late Timer timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      if (seconds > 0) {
        setState(() => seconds--);
      } else {
        timer.cancel();
      }
    });
  }

  String get timerText =>
      "${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}";

  void submitForm() {
    print("Email ID: ${_emailController.text}");
    if (_emailController.text.isEmpty || _otpController.text.isEmpty) {
      // Show an error message or handle validation
      showDialogBox(context, "Please fill in all required fields");
      return;
    }
    if (_otpController.text != _otp) {
      showDialogBox(context, "Invalid OTP. Please try again.");
      return;
    }

    navigateToPageWithoutAnimation(context, PancardCardScreens());
  }

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
            ),

            Text(
              "Personal Email ID",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),

        SizedBox(height: 12),
        Container(
          // decoration: BoxDecoration(color: Colors.red),
          width: double.infinity,
          height: height * 0.75,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Image.asset(
                      "assets/images/email_pic.png",
                      height: 150,
                    ),
                  ),
                  Text(
                    "Email ID*",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 6),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      hintText: "Enter your email ID",
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
              SizedBox(height: 16),
              Text("Enter OTP*", style: TextStyle(fontWeight: FontWeight.w500)),
              SizedBox(height: 6),
              OtpTextField(
                numberOfFields: 4,
                borderColor: Color(0xFF512DA8),
                //set to true to show as box or false to show as dash
                showFieldAsBox: true,
                //runs when a code is typed in
                onCodeChanged: (String code) {
                  //handle validation or checks here
                },
                //runs when every textfield is filled
                onSubmit: (String verificationCode) {
                  _otpController.text = verificationCode;
                },
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(color: Colors.black, fontSize: 15),
                        children: [
                          TextSpan(text: "Didn't receive it? "),
                          TextSpan(
                            text: "Resend Code",
                            style: TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = seconds == 0
                                  ? () {
                                      // Resend OTP logic here
                                      setState(() {
                                        seconds = 28; // restart
                                        startTimer();
                                      });
                                    }
                                  : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Text(
                    timerText,
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),
                ],
              ),
              Spacer(flex: 2),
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
                  child: Text("Verify", style: TextStyle(fontSize: 17)),
                ),
              ),
              SizedBox(height: 70),
            ],
          ),
        ),
      ],
    );
  }
}
