import 'package:credit_sea/auth/providers/user_provider.dart';
import 'package:credit_sea/auth/view/widgets/carousel.dart';
import 'package:credit_sea/core/theme/app_pallete.dart';
import 'package:credit_sea/core/widgets/loader.dart';
import 'package:credit_sea/core/widgets/show_dialog.dart';
import 'package:credit_sea/auth/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreatePasswordScreen extends StatefulWidget {
  final String phoneNumber;
  const CreatePasswordScreen({super.key, required this.phoneNumber});

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordControllertwo = TextEditingController();

  final AuthService authService = AuthService();

  bool _obscurePassword = true;

  void submit() async {
    final String phoneNumber = widget.phoneNumber;
    String password = passwordController.text;
    String confirmPassword = passwordControllertwo.text;

    // Regex to check for at least one special character
    final specialCharRegex = RegExp(r'[!@#$%^&*(),.?":{}|<>]');

    if (password == confirmPassword) {
      if (password.length >= 8 && specialCharRegex.hasMatch(password)) {
        print("Password Created: $password");

        authService.signUpUser(
          context: context,
          password: password,
          phoneNumber: phoneNumber,
        );
      } else if (password.length < 8) {
        showDialogBox(context, "Password must be at least 8 characters long");
      } else {
        showDialogBox(
          context,
          "Password must include at least 1 special character",
        );
      }
    } else {
      showDialogBox(context, "Passwords do not match");
      // Show error message
    }
  }

  void goBack() {
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    passwordController.dispose();
    passwordControllertwo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final _isLoading = context.watch<UserProvider>().isLoading;

    return Scaffold(
      backgroundColor: AppPallete.deepBlueTheme,
      body: SingleChildScrollView(
        child: _isLoading
            ? SizedBox(
                height: height,
                child: Loader(message: 'Creating your account...'),
              )
            : Column(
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
                            Row(
                              children: [
                                IconButton(
                                  onPressed: goBack,
                                  icon: Icon(Icons.arrow_back),
                                ),
                                Text(
                                  "Create a password",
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
                                "Enter password",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            SizedBox(height: 6),
                            TextField(
                              obscureText: _obscurePassword,
                              controller: passwordController,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                hintText: "Enter password",
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 18,
                                  horizontal: 14,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Re enter password",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            SizedBox(height: 6),
                            TextField(
                              obscureText: _obscurePassword,
                              controller: passwordControllertwo,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                hintText: "Re enter password",
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 18,
                                  horizontal: 14,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              "Password must be at least 8 characters long and include a mix of letters, numbers, and special characters.",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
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
                                onPressed: submit,
                                child: Text(
                                  "Proceed",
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
