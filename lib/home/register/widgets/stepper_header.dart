import 'package:credit_sea/home/provider/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StepperHeader extends StatefulWidget {
  const StepperHeader({super.key});

  @override
  State<StepperHeader> createState() => _StepperHeaderState();
}

class _StepperHeaderState extends State<StepperHeader> {
  late int _counter;

  void changeCounter(int value) {
    context.read<CounterProvider>().setCount(value);
  }

  @override
  Widget build(BuildContext context) {
    _counter = context.watch<CounterProvider>().count;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 22),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _stepItem("1", "Register", isActive: _counter == 1),
          SizedBox(width: 32),
          _stepItem("2", "Offer", isActive: _counter == 2),
          SizedBox(width: 32),
          _stepItem("3", "Approval", isActive: _counter == 3),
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
