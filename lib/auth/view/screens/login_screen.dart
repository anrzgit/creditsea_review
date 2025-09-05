import 'package:credit_sea/auth/view/widgets/carousel_login.dart';
import 'package:credit_sea/auth/view/widgets/carousel_otp.dart';
import 'package:credit_sea/auth/view/widgets/carousel_welcome.dart';
import 'package:credit_sea/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final List<Widget> viewsList = [
    const CorousalLogin(),
    const CarouselWelcome(),
    const CarouselOtp(),
  ];

  int _currentIndex = 0; // Track current carousel index

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPallete.deepBlueTheme,
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 80),
            child: CarouselSlider(
              items: viewsList,
              options: CarouselOptions(
                height: 400,
                aspectRatio: 16 / 9,
                viewportFraction: 0.8,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                scrollDirection: Axis.horizontal,
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: viewsList.asMap().entries.map((entry) {
              return Container(
                width: _currentIndex == entry.key
                    ? 24
                    : 10, // wider when active
                height: 10,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: _currentIndex == entry.key
                      ? Colors.white
                      : Colors.white.withOpacity(0.4),
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(10), // pill shape
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
