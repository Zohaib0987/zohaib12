import 'package:flutter/material.dart';
import 'package:food_fusion/constants/colors.dart';

class PickupScreen extends StatelessWidget {
  final List<Map<String, String>> orderItems;

  const PickupScreen({super.key, required this.orderItems});

  double _calcTotal() {
    double s = 0;
    for (var it in orderItems) {
      s += double.tryParse(it['price']!.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0;
    }
    return s;
  }

  @override
  Widget build(BuildContext context) {
    final total = _calcTotal();
    return Scaffold(
      backgroundColor: creamBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(
              child: Text(
                "Pickup Status 🚗",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: brownDark,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: shadowBrown,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Order Summary",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: textBrown,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text("Items: ${orderItems.length}",
                        style: const TextStyle(color: Colors.black87)),
                    const SizedBox(height: 6),
                    Text(
                      "Total: \$${total.toStringAsFixed(2)}",
                      style: TextStyle(
                        color: primaryOrange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ]),
            ),
            const SizedBox(height: 16),
            Text(
              "Pickup Instructions:",
              style: TextStyle(fontWeight: FontWeight.bold, color: textBrown),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: accentOrange.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: accentOrange),
              ),
              child: const Text(
                  "Please arrive within 20 minutes of placing order. Show your order id at counter for pickup."),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: ListView.builder(
                itemCount: orderItems.length,
                itemBuilder: (c, i) {
                  final it = orderItems[i];
                  return ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        it['image']!,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Icon(Icons.fastfood, color: primaryOrange),
                      ),
                    ),
                    title: Text(
                      it['name']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: brownDark,
                      ),
                    ),
                    trailing: Text(
                      it['price']!,
                      style: TextStyle(
                        color: primaryOrange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentOrange,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text("Thanks! Your pickup is confirmed."),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: brownDark,
                    ),
                  );
                },
                child: Text(
                  "I am on my way",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ]),
        ),
      ),
    );
  }
}
