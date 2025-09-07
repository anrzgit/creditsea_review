import 'package:credit_sea/core/functions/navigate.dart';
import 'package:credit_sea/core/widgets/show_dialog.dart';
import 'package:credit_sea/home/email_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PersonalDetailsForm extends StatefulWidget {
  const PersonalDetailsForm({super.key});

  @override
  State<PersonalDetailsForm> createState() => _PersonalDetailsFormState();
}

class _PersonalDetailsFormState extends State<PersonalDetailsForm> {
  final List<String> genders = ["Male", "Female", "Other"];
  final List<String> maritalStatus = ["Single", "Married", "Divorced"];
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  String? _selectedGender;
  String? _selectedMaritalStatus;
  DateTime? _selectedDate;

  void _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _onGenderChanged(String? newValue) {
    setState(() {
      _selectedGender = newValue;
    });
  }

  void _onMaritalStatusChanged(String? newValue) {
    setState(() {
      _selectedMaritalStatus = newValue;
    });
  }

  void submitForm() {
    print("First Name: ${_firstNameController.text}");
    print("Last Name: ${_lastNameController.text}");
    print("Gender: $_selectedGender");
    print("Marital Status: $_selectedMaritalStatus");
    print("Date of Birth: $_selectedDate");
    if (_firstNameController.text.isEmpty ||
        _lastNameController.text.isEmpty ||
        _selectedGender == null ||
        _selectedMaritalStatus == null ||
        _selectedDate == null) {
      // Show an error message or handle validation
      showDialogBox(context, "Please fill in all required fields");
      return;
    }
    navigateToPageWithoutAnimation(context, EmailScreen());
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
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
              "Personal Details",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 12),
        SizedBox(
          height: height * 0.75,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "First Name*",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: 6),
                        TextField(
                          controller: _firstNameController,
                          decoration: InputDecoration(
                            hintText: "Your first name",
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Last Name*",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: 6),
                        TextField(
                          controller: _lastNameController,
                          decoration: InputDecoration(
                            hintText: "Your last name",
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              _dropdownField("Gender*", hint: "Select your gender"),
              SizedBox(height: 20),
              _dateField("Date of Birth*"),
              SizedBox(height: 20),
              _dropdownField("Your Marital Status *", hint: "Select"),
              SizedBox(height: 36),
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
                  child: Text("Continue", style: TextStyle(fontSize: 17)),
                ),
              ),
              SizedBox(height: 70),
            ],
          ),
        ),
      ],
    );
  }

  Widget _dropdownField(String label, {String? hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
        SizedBox(height: 6),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: label.contains("Marital")
                  ? _selectedMaritalStatus
                  : _selectedGender,
              isExpanded: true,
              hint: Text(hint ?? ""),
              items: label.contains("Marital")
                  ? maritalStatus
                        .map(
                          (status) => DropdownMenuItem<String>(
                            value: status,
                            child: Text(status),
                          ),
                        )
                        .toList()
                  : genders
                        .map(
                          (gender) => DropdownMenuItem<String>(
                            value: gender,
                            child: Text(gender),
                          ),
                        )
                        .toList(),
              onChanged: (value) {
                if (label.contains("Marital")) {
                  _onMaritalStatusChanged(value);
                } else {
                  _onGenderChanged(value);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _dateField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
        SizedBox(height: 6),
        TextField(
          controller: TextEditingController(
            text: _selectedDate != null
                ? DateFormat('dd - MM - yyyy').format(_selectedDate!)
                : "",
          ),
          decoration: InputDecoration(
            hintText: _selectedDate != null
                ? DateFormat('dd - MM - yyyy').format(_selectedDate!)
                : "DD - MM - YYYY",
            suffixIcon: Icon(Icons.calendar_month_outlined, size: 20),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
          readOnly: true,
          onTap: () {
            _pickDate();
          },
        ),
      ],
    );
  }
}
