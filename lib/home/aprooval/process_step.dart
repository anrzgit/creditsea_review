import 'package:flutter/material.dart';

enum ProcessState { active, pending, normal }

class LoanProgressStepper extends StatelessWidget {
  final int status; // Current progress status (0 to steps.length-1)
  final List<String> steps;

  const LoanProgressStepper({
    super.key,
    required this.status,
    required this.steps,
  });

  ProcessState getStepState(int index) {
    if (index < status) {
      return ProcessState.active;
    } else if (index == status) {
      return ProcessState.pending;
    } else {
      return ProcessState.normal;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(steps.length * 2 - 1, (i) {
        if (i.isOdd) {
          return Container(width: 2, height: 16, color: Color(0xFFDBE2EA));
        }

        final stepIndex = i ~/ 2;
        final state = getStepState(stepIndex);

        return Container(
          margin: EdgeInsets.symmetric(vertical: 2),
          padding: EdgeInsets.symmetric(horizontal: 2),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                width: 2,
                color: state == ProcessState.active
                    ? Colors.green
                    : state == ProcessState.pending
                    ? Colors.blue
                    : Color(0xFFDBE2EA),
              ),
            ),
            child: ListTile(
              leading: Icon(
                state == ProcessState.active
                    ? Icons.check_circle_outline
                    : Icons.event_note,
                color: state == ProcessState.active
                    ? Colors.green
                    : state == ProcessState.pending
                    ? Colors.blue
                    : Color(0xFF93A0B0),
              ),
              title: Text(
                steps[stepIndex],
                style: TextStyle(
                  color: state == ProcessState.active
                      ? Colors.green
                      : state == ProcessState.pending
                      ? Colors.blue
                      : Color(0xFF515C6F),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
