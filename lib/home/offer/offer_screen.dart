import 'package:credit_sea/home/provider/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key});

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  void submitForm() {
    // Handle form submission logic here
    print("Form submitted");
  }

  void _extendOffer() {
    // Handle extend offer logic here
    print("Extend offer clicked");
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CounterProvider>().setCount(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Our Offerings",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),

        SizedBox(height: 12),
        Container(
          width: double.infinity,
          height: height * 0.75,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors
                            .pink, // make sure there's a bg color so shadow shows
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                      child: Image.asset("assets/images/coin.png", height: 250),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: width * 0.6,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                        children: [
                          TextSpan(
                            text: 'Congratulations! ',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const TextSpan(text: 'We can offer you '),
                          const TextSpan(
                            text: 'Rs. 10,000',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const TextSpan(text: ' Amount Within '),
                          const TextSpan(
                            text: '30 minutes',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const TextSpan(
                            text: ' for 90 days, with a payable amount of ',
                          ),
                          const TextSpan(
                            text: 'Rs. 10,600.',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const TextSpan(text: ' Just with few more steps. \n'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: width * 0.8,
                    child: Text(
                      "Proceed further to",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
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
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _extendOffer,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Color(0xFF086AF8), width: 2),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text("Extend Offer", style: TextStyle(fontSize: 17)),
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
