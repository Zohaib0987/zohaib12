import 'package:flutter/material.dart';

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
      backgroundColor: const Color(0xFFFFF8E7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Text("Pickup Status 🚗", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.brown.shade800))),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.orange.shade100, blurRadius: 8, offset: const Offset(0, 4))]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text("Order Summary", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.brown.shade700)),
                const SizedBox(height: 8),
                Text("Items: ${orderItems.length}", style: const TextStyle(color: Colors.black87)),
                const SizedBox(height: 6),
                Text("Total: \$${total.toStringAsFixed(2)}", style: const TextStyle(color: Color(0xFFE38B29), fontWeight: FontWeight.bold)),
              ]),
            ),
            const SizedBox(height: 16),
            const Text("Pickup Instructions:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.orange.shade200)),
              child: const Text("Please arrive within 20 minutes of placing order. Show your order id at counter for pickup."),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: ListView.builder(
                itemCount: orderItems.length,
                itemBuilder: (c, i) {
                  final it = orderItems[i];
                  return ListTile(
                    leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(it['image']!, width: 56, height: 56, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.fastfood, color: Colors.orange))),
                    title: Text(it['name']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.brown)),
                    trailing: Text(it['price']!, style: const TextStyle(color: Color(0xFFE38B29), fontWeight: FontWeight.bold)),
                  );
                },
              ),
            ),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Thanks! Your pickup is confirmed."), behavior: SnackBarBehavior.floating));
                },
                child: const Text( "I am on my way", style: TextStyle( color: Colors.black45,fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 12),
          ]),
        ),
      ),
    );
  }
}
