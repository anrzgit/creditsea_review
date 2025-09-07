import 'package:credit_sea/core/functions/navigate.dart';
import 'package:credit_sea/core/widgets/show_dialog.dart';
import 'package:credit_sea/home/offer/offer_screen.dart';
import 'package:credit_sea/home/offer/widget/offer_form.dart';
import 'package:flutter/material.dart';

class PanCardFormScreen extends StatefulWidget {
  const PanCardFormScreen({super.key});

  @override
  State<PanCardFormScreen> createState() => _PanCardFormScreenState();
}

class _PanCardFormScreenState extends State<PanCardFormScreen> {
  final TextEditingController _panCardNumberController =
      TextEditingController();

  final _panCardNumber = '0000';

  void submitForm() {
    print("PAN Card Number: ${_panCardNumberController.text}");
    if (_panCardNumberController.text.isEmpty) {
      showDialogBox(context, "Please fill in your PAN Card Number");
      return;
    }
    if (_panCardNumberController.text != _panCardNumber) {
      showDialogBox(context, "Invalid PAN Card Number. Please try again.");
      return;
    }
    navigateToPageWithoutAnimation(context, OfferScreen());
  }

  @override
  void dispose() {
    _panCardNumberController.dispose();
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
              "Verify PAN Number",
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
                      "assets/images/pan_card_pic.png",
                      height: 150,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Enter Your PAN Number*",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    controller: _panCardNumberController,
                    decoration: InputDecoration(
                      hintText: "e.g., ABCDE1234F",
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
