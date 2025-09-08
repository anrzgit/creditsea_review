import 'package:credit_sea/auth/providers/user_provider.dart';
import 'package:credit_sea/auth/view/screens/login_screen.dart';
import 'package:credit_sea/auth/view/screens/opt_verificaion_screen.dart';
import 'package:credit_sea/auth/view/widgets/carousel.dart';
import 'package:credit_sea/core/functions/navigate.dart';
import 'package:credit_sea/core/functions/showsnackbar.dart';
import 'package:credit_sea/core/theme/app_pallete.dart';
import 'package:credit_sea/core/widgets/loader.dart';
import 'package:credit_sea/core/widgets/show_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController mobileController = TextEditingController();
  bool termsAccepted = false;

  void submitSignUp() {
    print("Mobile Number: ${mobileController.text}");
    if (mobileController.text.length != 10) {
      showDialogBox(context, "Please enter a valid 10-digit mobile number");
      return;
    }
    if (termsAccepted) {
      navigateToPageWithoutAnimation(
        context,
        OptVerificaionScreen(phoneNumber: mobileController.text),
      );
    } else {
      showSnackBar(context, "Please accept the terms and conditions");
    }
  }

  void navigateToLogIn() {
    navigateToPageWithoutAnimation(context, const LoginScreen());
  }

  @override
  void dispose() {
    mobileController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final _isLoading = context.watch<UserProvider>().isLoading;
    return Scaffold(
      backgroundColor: AppPallete.deepBlueTheme,
      body: _isLoading
          ? const Loader(message: 'Signing up...')
          : SingleChildScrollView(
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
                          children: [
                            Text(
                              "Welcome to Credit Sea!",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 22),
                            // Mobile number
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Mobile Number",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            SizedBox(height: 6),
                            Row(
                              children: [
                                Container(
                                  width: 69,
                                  height: 54,
                                  padding: EdgeInsets.symmetric(horizontal: 6),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.grey.shade300,
                                    ),
                                    borderRadius: BorderRadius.circular(7),
                                    color: Colors.white,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.network(
                                        'https://flagcdn.com/w20/in.png',
                                        width: 24,
                                        height: 16,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        "+91",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    controller: mobileController,
                                    keyboardType: TextInputType.phone,
                                    decoration: InputDecoration(
                                      hintText: "Please enter your mobile no.",
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 18,
                                        horizontal: 14,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(7),
                                      ),
                                      filled: true,
                                      fillColor: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            Row(
                              children: [
                                Checkbox(
                                  value: termsAccepted,
                                  onChanged: (value) {
                                    setState(() {
                                      termsAccepted = value ?? false;
                                    });
                                  },
                                ),
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ), // base style
                                      children: [
                                        TextSpan(
                                          text:
                                              "By continuing, you agree to our ",
                                        ),
                                        TextSpan(
                                          text: "privacy policies",
                                          style: TextStyle(
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                        TextSpan(text: " and "),
                                        TextSpan(
                                          text: "Terms & Conditions.",
                                          style: TextStyle(
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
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
                                onPressed: submitSignUp,
                                child: Text(
                                  "Request OTP",
                                  style: TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: height * 0.1),
                            TextButton(
                              onPressed: () => navigateToLogIn(),
                              child: Text(
                                "Existing User? Sign in",
                                style: TextStyle(
                                  color: AppPallete.deepBlueTheme,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                            ),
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
