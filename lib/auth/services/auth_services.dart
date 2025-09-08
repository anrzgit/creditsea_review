import 'dart:convert';
import 'dart:io';

import 'package:credit_sea/auth/view/screens/login_screen.dart';
import 'package:credit_sea/auth/view/screens/signup_screen.dart';
import 'package:credit_sea/core/functions/navigate.dart';
import 'package:credit_sea/home/personal_deatil_screen.dart';
import 'package:credit_sea/models/user_model.dart';
import 'package:credit_sea/auth/providers/user_provider.dart';
import 'package:credit_sea/utils/constants.dart';
import 'package:credit_sea/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  void signUpUser({
    required BuildContext context,
    required String phoneNumber,
    String? email,
    required String password,
    String? name,
  }) async {
    var userProvider = Provider.of<UserProvider>(context, listen: false);
    final navigator = Navigator.of(context);

    try {
      userProvider.setLoading(true);

      User user = User(
        id: '',
        phoneNumber: phoneNumber,
        name: name ?? '',
        password: password,
        email: email ?? '',
        token: '',
      );

      http.Response res = await http.post(
        Uri.parse('${Constants.uri}/auth/sign-up/phone-number'),
        body: user.toJson(),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () async {
          userProvider.setLoading(false);
          print('this is res');
          print('Response body: ${res.body}');
          showSnackBar(
            context,
            'Account created! Login with the same credentials!',
          );
          await navigator.pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const LoginScreen()),
            (route) => false,
          );
          print('User registered successfully');
        },
      );
    } catch (e) {
      userProvider.setLoading(false);
      print(e);
      showSnackBar(context, e.toString());
    }
  }

  void signInUser({
    required BuildContext context,
    required String phoneNumber,
    required String password,
  }) async {
    var userProvider = Provider.of<UserProvider>(context, listen: false);
    try {
      userProvider.setLoading(true);
      final navigator = Navigator.of(context);

      http.Response res;
      try {
        res = await http.post(
          Uri.parse('${Constants.uri}/auth/sign-in/phone-number'),
          body: jsonEncode({'phoneNumber': phoneNumber, 'password': password}),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
        );
      } on SocketException {
        userProvider.setLoading(false);
        showSnackBar(context, "No Internet connection or server is offline");
        return;
      } catch (e) {
        userProvider.setLoading(false);
        showSnackBar(context, "Failed to connect to server: $e");
        return;
      }

      if (res.statusCode != 200) {
        userProvider.setLoading(false);
        showSnackBar(
          context,
          "Login failed. Please check credentials or try again.",
        );
        return;
      }

      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () async {
          final jsonBody = jsonDecode(res.body);
          final token = jsonBody['data']?['token'];
          final userData = jsonBody['data']?['user'];

          if (token == null || token is! String) {
            throw Exception('Token missing or invalid in response');
          }

          User user = User.fromJson(userData);
          user = User(
            id: user.id,
            phoneNumber: user.phoneNumber,
            name: user.name,
            email: user.email,
            password: user.password,
            token: token,
          );

          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('x-auth-token', token);
          await prefs.setString('user-data', user.toJson());

          navigator.pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (context) => const PersonalDetailScreen(),
            ),
            (route) => false,
          );
        },
      );
      userProvider.setLoading(false);
    } catch (e) {
      userProvider.setLoading(false);
      showSnackBar(context, e.toString());
    }
  }

  // get user data
  void getUserData(BuildContext context) async {
    try {
      var userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.setLoading(true);

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('x-auth-token');

      if (token == null) {
        prefs.setString('x-auth-token', '');
      }

      var tokenRes = await http.post(
        Uri.parse('${Constants.uri}/user/:${userProvider.user.id}'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
      );

      var response = jsonDecode(tokenRes.body);

      if (response == true) {
        http.Response userRes = await http.get(
          Uri.parse('${Constants.uri}/'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'x-auth-token': token,
          },
        );

        // Assuming userRes.body has nested shape { data: { user: {...} } }
        final responseMap = jsonDecode(userRes.body);
        userProvider.setUser(jsonDecode(userRes.body)['data']['user']);
        print('User token in auth_services.dart: ${userProvider.user.token}');

        print('User Data: ${jsonDecode(userRes.body)['data']['user']}');
      }
      userProvider.setLoading(false);
    } catch (e) {
      var userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.setLoading(false);
      showSnackBar(context, e.toString());
    }
  }

  void signOut(BuildContext context) async {
    final navigator = Navigator.of(context);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('x-auth-token', '');
    prefs.setString('user-data', '');
    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const SignUpScreen()),
      (route) => false,
    );
  }
}
