import 'package:credit_sea/auth/view/screens/create_password_screen.dart';
import 'package:credit_sea/auth/view/widgets/carousel.dart';
import 'package:credit_sea/core/functions/navigate.dart';
import 'package:credit_sea/core/widgets/show_dialog.dart';
import 'package:credit_sea/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class OptVerificaionScreen extends StatefulWidget {
  final String phoneNumber;
  const OptVerificaionScreen({super.key, required this.phoneNumber});

  @override
  State<OptVerificaionScreen> createState() => _OptVerificaionScreenState();
}

class _OptVerificaionScreenState extends State<OptVerificaionScreen> {
  final TextEditingController otpController = TextEditingController();
  late String phoneNumber = widget.phoneNumber; // Example phone number
  final String timeOut = "00:30"; // Example OTP for verification
  final String otp = "0000"; // Example OTP for verification

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  void goBack() {
    Navigator.of(context).pop();
  }

  void verifyOtp() {
    if (otpController.text == otp) {
      navigateToPageWithoutAnimation(
        context,
        CreatePasswordScreen(phoneNumber: phoneNumber),
      );
    } else {
      showDialogBox(context, "Invalid OTP. Please try again.", title: "Error");
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppPallete.deepBlueTheme,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CarouselScreen(),
            const SizedBox(height: 24),
            Container(
              padding: EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.topRight,
                  colors: [Color(0xFF0075FF), Color(0xFF00AE76)],
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  color: Colors.white,
                ),

                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 24,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: goBack,
                            icon: Icon(Icons.arrow_back),
                          ),
                          Text(
                            "Enter OTP",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 22),
                      // Mobile number
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Verify OTP, Sent on +91 $phoneNumber ",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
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
                          otpController.text = verificationCode;
                        },
                      ),
                      SizedBox(height: 12),
                      Text(
                        timeOut,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: height * 0.08),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppPallete.gradient2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 1,
                          ),
                          onPressed: () {
                            verifyOtp();
                          },
                          child: Text(
                            "Verify",
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.1),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
