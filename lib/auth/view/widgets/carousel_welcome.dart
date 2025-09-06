import 'package:flutter/material.dart';

class CarouselWelcome extends StatelessWidget {
  const CarouselWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset('./assets/images/brand_logo.png', width: width * 0.4),
          SizedBox(height: 20),
          Image.asset('./assets/images/cs_welcome.png', width: width * 0.35),
          SizedBox(height: 20),
          Text(
            'Flexible Loan Options',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4),
          Text(
            'Loan types to cater to different financial needs',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 900),
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
