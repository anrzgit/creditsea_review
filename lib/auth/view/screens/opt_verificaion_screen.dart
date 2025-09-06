import 'package:credit_sea/auth/view/widgets/carousel.dart';
import 'package:credit_sea/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class OptVerificaionScreen extends StatefulWidget {
  const OptVerificaionScreen({super.key});

  @override
  State<OptVerificaionScreen> createState() => _OptVerificaionScreenState();
}

class _OptVerificaionScreenState extends State<OptVerificaionScreen> {
  final TextEditingController otpController = TextEditingController();
  final String phoneNumber = "9876543210"; // Example phone number
  final String timeOut = "00:30"; // Example OTP for verification

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  void goBack() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppPallete.deepBlueTheme,
      body: Column(
        children: [
          CarouselScreen(),
          const SizedBox(height: 24),
          Expanded(
            child: Container(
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
                  child: SingleChildScrollView(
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
                        TextField(
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          decoration: InputDecoration(
                            counterText: "",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppPallete.deepBlueTheme,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            hintText: "Enter 6-digit OTP",
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          timeOut,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 18),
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
                            onPressed: () {},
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
            ),
          ),
        ],
      ),
    );
  }
}
