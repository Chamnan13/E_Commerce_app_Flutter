import 'package:e_commerce_app/features/payment/payment_screen.dart';
import 'package:flutter/material.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _PaymentMethodScreenState createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  String selectedMethod = 'Paypal';

  final List<PaymentOption> options = [
    PaymentOption(
      "Master Card",
      "assets/cart/master-card-logo-png_seeklogo-89117.png",
    ),
    PaymentOption("Paypal", "assets/cart/paypal-checkout-addon.png"),
    PaymentOption("Visa", "assets/cart/visa-cart3.png"),
    PaymentOption("Stripe", "assets/cart/Stripe-wordmark-slate-small.webp"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.grey[300],
        leadingWidth: 80,
        leading: Padding(
          padding: EdgeInsets.all(4),
          child: Center(
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 4,
                    offset: Offset(0, 2),
                    color: Colors.black26,
                  ),
                ],
              ),
              padding: EdgeInsets.all(0.2),
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () {
                  Navigator.maybePop(context);
                },
              ),
            ),
          ),
        ),
        title: Text("Payment Methods", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ...options.map((option) => buildPaymentOption(option)).toList(),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PaymentScreen()),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Selected: $selectedMethod")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text("Continue", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPaymentOption(PaymentOption option) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:
              selectedMethod == option.name
                  ? Colors.blue
                  : Colors.grey.shade300,
          width: 1.5,
        ),
      ),
      child: ListTile(
        leading: Image.asset(option.iconPath, width: 40),
        title: Text(option.name),
        trailing: Radio<String>(
          value: option.name,
          groupValue: selectedMethod,
          onChanged: (value) {
            setState(() {
              selectedMethod = value!;
            });
          },
        ),
        onTap: () {
          setState(() {
            selectedMethod = option.name;
          });
        },
      ),
    );
  }
}

class PaymentOption {
  final String name;
  final String iconPath;

  PaymentOption(this.name, this.iconPath);
}
