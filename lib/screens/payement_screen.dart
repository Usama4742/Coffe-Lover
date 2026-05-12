import 'package:flutter/material.dart';
import 'package:coffee_lover/widgets/theme.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedMethod = "Card";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CoffeColors.dark,

      appBar: AppBar(
        backgroundColor: CoffeColors.dark,
        shadowColor: CoffeColors.grey,
        elevation: 5,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ),
        title: const Text(
          "Payement Screen",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 30,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ================= PAYMENT OPTIONS =================
            _paymentTile(
              title: "Credit / Debit Card",
              icon: Icons.credit_card,
              value: "Card",
            ),

            _paymentTile(
              title: "Cash on Delivery",
              icon: Icons.money,
              value: "Cash",
            ),

            _paymentTile(
              title: "JazzCash / EasyPaisa",
              icon: Icons.account_balance_wallet,
              value: "Wallet",
            ),

            const Spacer(),

            /// ================= PAY BUTTON =================
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: CoffeColors.primary,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Order Placed Successfully 🎉"),
                    ),
                  );

                  Navigator.pop(context);
                },
                child: const Text(
                  "Confirm Order",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentTile({
    required String title,
    required IconData icon,
    required String value,
  }) {
    final isSelected = selectedMethod == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMethod = value;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? CoffeColors.primary : Colors.white10,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(color: Colors.white)),
            const Spacer(),
            if (isSelected) const Icon(Icons.check_circle, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
