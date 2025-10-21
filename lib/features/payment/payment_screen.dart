import 'package:e_commerce_app/core/app_color.dart';
import 'package:e_commerce_app/widgets/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryController = TextEditingController();
  final securityCodeController = TextEditingController();
  final zipController = TextEditingController();

  String? validateCardNumber(String? value) {
    if (value == null) return 'Enter a 16-digit card number';
    final digits = value.replaceAll(RegExp(r'\s+'), '');
    if (digits.length != 16 || !RegExp(r'^\d{16}$').hasMatch(digits)) {
      return 'Enter a 16-digit card number';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final cartItems = cartProvider.cartItem;

    double totalPrice = 0;
    for (var item in cartItems) {
      totalPrice += item.product.price * item.quantity;
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        centerTitle: true,
        title: Text(
          'Payment',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        leadingWidth: 90,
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
      ),
      backgroundColor: Colors.grey[300],
      body: Column(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Card Logos
                  Padding(
                    padding: const EdgeInsets.all(40),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 60,
                          height: 40,
                          padding: const EdgeInsets.only(
                            top: 2,
                            left: 2,
                            right: 2,
                            bottom: 2,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.circular(6),
                            color: Colors.grey[100],
                          ),
                          child: Image.asset(
                            'assets/cart/visa-cart3.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          width: 60,
                          height: 40,
                          padding: const EdgeInsets.only(
                            top: 2,
                            left: 2,
                            right: 2,
                            bottom: 2,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.circular(6),
                            color: Colors.grey[100],
                          ),
                          child: Image.asset(
                            'assets/cart/Stripe-wordmark-slate-small.webp',
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          width: 60,
                          height: 40,
                          padding: const EdgeInsets.only(
                            top: 2,
                            left: 2,
                            right: 2,
                            bottom: 2,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.circular(6),
                            color: Colors.grey[100],
                          ),
                          child: Image.asset(
                            'assets/cart/master-card-logo-png_seeklogo-89117.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          width: 60,
                          height: 40,
                          padding: const EdgeInsets.only(
                            top: 2,
                            left: 2,
                            right: 2,
                            bottom: 2,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.circular(6),
                            color: Colors.grey[100],
                          ),
                          child: Image.asset(
                            'assets/cart/paypal-checkout-addon.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Payment amount", style: TextStyle(fontSize: 16)),
                      Text(
                        "\$${totalPrice.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
                  SizedBox(height: 20),
                  buildTextField("Card name", nameController),
                  SizedBox(height: 10),
                  Stack(
                    children: [
                      buildTextField(
                        "Card number",
                        cardNumberController,
                        validator: validateCardNumber,
                      ),
                    ],
                  ),

                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: buildTextField(
                          "Expiry date",
                          expiryController,
                          hint: "MM / YY",
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: buildTextField(
                          "Security code",
                          securityCodeController,
                          obscureText: true,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),
                  buildTextField("ZIP/Postal code", zipController),
                  SizedBox(height: 20),

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.greenBold,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Payment processing...")),
                        );
                      }
                    },
                    icon: Icon(Icons.lock_outline, color: Colors.white),
                    label: Text(
                      "Pay \$${totalPrice.toStringAsFixed(2)}",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        surfaceTintColor: Colors.blue,
                        backgroundColor: const Color.fromARGB(255, 19, 222, 19),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Pay with",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_sharp,
                            color: Colors.black,
                          ),
                          Text(
                            "link",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTextField(
    String label,
    TextEditingController controller, {
    bool obscureText = false,
    String hint = '',
    String? Function(String?)? validator,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        fillColor: Colors.grey.shade100,
        filled: true,
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        suffixIcon:
            (label == "Security code" || label == "ZIP/Postal code")
                ? Icon(Icons.help_outline)
                : null,
      ),
      //validator: validator,
    );
  }
}
