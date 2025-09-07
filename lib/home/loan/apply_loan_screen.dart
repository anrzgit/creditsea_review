import 'package:credit_sea/core/functions/navigate.dart';
import 'package:credit_sea/core/widgets/show_dialog.dart';
import 'package:credit_sea/home/aprooval/aprooval_screen.dart';
import 'package:credit_sea/utils/utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ApplyLoanScreen extends StatefulWidget {
  const ApplyLoanScreen({super.key});

  @override
  State<ApplyLoanScreen> createState() => _ApplyLoanScreenState();
}

class _ApplyLoanScreenState extends State<ApplyLoanScreen> {
  final List<String> _purposeOfLoan = [
    "Business",
    "Education",
    "Medical",
    "Personal",
    "Other",
  ];

  String? _selectedPurpose;
  double principal = 30000;
  double tenure = 40;
  double interestRate = 1.0;
  double totalPayable = 0.0;
  double interest = 1.0;

  final currencyFormatter = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹ ',
    decimalDigits: 0,
  );

  final currency = NumberFormat.simpleCurrency(
    locale: 'en_IN',
    decimalDigits: 0,
    name: '₹',
  );

  void calculateTotalPayable() {
    double interest = (principal * interestRate * tenure) / 100;
    double processingFee = (principal * 10) / 100; // 10% processing fee
    totalPayable = principal + interest + processingFee;
  }

  void _apply() {
    if (_selectedPurpose == null) {
      showDialogBox(context, "Please select a purpose for the loan.");
      return;
    }
    navigateToPageWithoutAnimation(context, AproovalScreen());
  }

  void _cancelApplication() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            // gradient: LinearGradient(
            //   begin: Alignment.topCenter,
            //   end: Alignment.bottomCenter,
            //   colors: [Color(0xFF086AF8), Color(0xFF00C6FF)],
            // ),
          ),
          height: height,
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset('assets/images/brand_logo2.png', height: 100),
                Container(
                  width: double.infinity,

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
                  child: Container(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(width: 8),
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Icons.arrow_back),
                            ),
                            SizedBox(width: 16),
                            Text(
                              "Apply for a Loan",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24),
                        _introductionSection(),
                        SizedBox(height: 24),
                        _purposeOfLoanDropdownField(),
                        SizedBox(height: 24),
                        _sliderSection(),
                        SizedBox(height: 24),
                        _outroInformationSection(),
                        SizedBox(height: 24),
                        _submitButtonSection(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _introductionSection() {
    return Container(
      child: Column(
        children: [
          Text(
            "We've calculated your loan eligibility. Select your preferred loan amount and tenure.",
            style: TextStyle(fontSize: 15),
          ),
          SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    color: Color(0xFF93A0B0),
                    radius: Radius.circular(8),
                    strokeWidth: 1,
                    dashPattern: [6, 4],
                    padding: EdgeInsets.zero,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    alignment: Alignment.center,
                    child: Text(
                      "Interest Per Day 1%",
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF515C6F),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    color: Color(0xFF93A0B0),
                    radius: Radius.circular(8),
                    strokeWidth: 1,
                    dashPattern: [6, 4],
                    padding: EdgeInsets.zero,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    alignment: Alignment.center,
                    child: Text(
                      "Processing Fee 10%",
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF515C6F),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _purposeOfLoanDropdownField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Purpose of Loan", style: TextStyle(fontWeight: FontWeight.w500)),
        SizedBox(height: 6),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedPurpose,
              isExpanded: true,
              hint: Text("Select purpose of loan"),
              items: _purposeOfLoan.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedPurpose = value;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _sliderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Principal Amount",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                currencyFormatter.format(principal),
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
        // Principal Amount Slider
        Slider(
          min: 10000,
          max: 50000,
          divisions: 8,
          value: principal,
          activeColor: Colors.blue,
          inactiveColor: Colors.blue.shade100,
          onChanged: (v) {
            setState(() {
              principal = v;
              calculateTotalPayable();
            });
          },
        ),
        SizedBox(height: 16),
        // Tenure Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Tenure",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                "${tenure.round()} Days",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
        // Tenure Slider
        Slider(
          min: 20,
          max: 45,
          divisions: 25,
          value: tenure,
          activeColor: Colors.blue,
          inactiveColor: Colors.blue.shade100,
          onChanged: (v) {
            setState(() {
              tenure = v;
              calculateTotalPayable();
            });
          },
        ),
        // Bottom Range Texts
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "20 Days",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            Text(
              "45 Days",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
      ],
    );
  }

  Widget _outroInformationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: LinearGradient(
              colors: [Color(0xFF7AEAFF), Color(0xFF1AABFD)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: EdgeInsets.all(2),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              children: [
                _summaryRow(
                  'Principle Amount',
                  currency.format(principal),
                  textColor: Color(0xFF0098DB),
                  isBold: true,
                ),
                SizedBox(height: 10),
                _summaryRow(
                  'Interest',
                  '${interest.toStringAsFixed(0)}%',
                  textColor: Color(0xFF0098DB),
                ),
                SizedBox(height: 10),
                _summaryRow(
                  'Total Payable',
                  currency.format(totalPayable),
                  textColor: Color(0xFF0098DB),
                  isBold: true,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 20),
        Center(
          child: Text(
            'Thank you for choosing CreditSea. Please\naccept to proceed with the loan details.',
            style: TextStyle(
              color: Color(0xFF25A7B4),
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _summaryRow(
    String label,
    String value, {
    Color textColor = Colors.black,
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 16)),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            color: textColor,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _submitButtonSection() {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _apply,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF086AF8),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text("Apply", style: TextStyle(fontSize: 17)),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _cancelApplication,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Color(0xFF086AF8), width: 2),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text("Cancel", style: TextStyle(fontSize: 17)),
            ),
          ),
        ],
      ),
    );
  }
}
