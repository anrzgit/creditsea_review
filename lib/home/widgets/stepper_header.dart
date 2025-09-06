import 'package:flutter/material.dart';

class StepperHeader extends StatelessWidget {
  const StepperHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 22),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _stepItem("1", "Register", isActive: true),
          SizedBox(width: 32),
          _stepItem("2", "Offer"),
          SizedBox(width: 32),
          _stepItem("3", "Approval"),
        ],
      ),
    );
  }

  Widget _stepItem(String num, String label, {bool isActive = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: isActive ? Colors.blue : Colors.grey.shade300,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            num,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.black54,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(width: 8), // spacing between circle and text
        Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.blue : Colors.black54,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
