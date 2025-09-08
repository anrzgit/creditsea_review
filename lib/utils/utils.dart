import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void showSnackBar(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}

Future<void> httpErrorHandle({
  required http.Response response,
  required BuildContext context,
  required VoidCallback onSuccess,
}) async {
  try {
    print('httpErrorHandle called with status: ${response.statusCode}');
    if (response.statusCode >= 200 && response.statusCode < 300) {
      onSuccess();
    } else if (response.statusCode == 400) {
      print('Error 400: ${jsonDecode(response.body)['msg']}');
      showSnackBar(context, jsonDecode(response.body)['msg']);
    } else if (response.statusCode == 500) {
      print('Error 500: ${jsonDecode(response.body)['error']}');
      showSnackBar(context, jsonDecode(response.body)['error']);
    } else {
      print('Other error: ${response.body}');
      showSnackBar(context, response.body);
    }
  } catch (e) {
    print('Exception in httpErrorHandle: $e');
  }
}
