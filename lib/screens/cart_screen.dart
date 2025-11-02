import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  final List<Map<String, String>> cartItems;
  final Function(int) onRemoveAt;
  final VoidCallback onCheckout;

  const CartScreen({super.key, required this.cartItems, required this.onRemoveAt, required this.onCheckout});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double calculateTotal() {
    double total = 0;
    for (var item in widget.cartItems) {
      total += double.tryParse(item['price']!.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final total = calculateTotal();
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8E7),
        elevation: 0,
        centerTitle: true,
        title: const Text("Your Cart 🛒", style: TextStyle(color: Color(0xFF4B2E05), fontWeight: FontWeight.bold)),
      ),
      body: widget.cartItems.isEmpty
          ? const Center(child: Text("Your cart is empty 😢", style: TextStyle(color: Color(0xFF8B6B3F), fontSize: 18)))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [
                    BoxShadow(color: const Color.fromRGBO(255, 152, 0, 0.15), blurRadius: 10, offset: const Offset(0, 4))
                  ]),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(item['image']!, width: 60, height: 60, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.fastfood, color: Colors.orange, size: 40))),
                    title: Text(item['name']!, style: const TextStyle(color: Color(0xFF4B2E05), fontWeight: FontWeight.bold)),
                    subtitle: Text(item['price']!, style: const TextStyle(color: Color(0xFFE38B29), fontWeight: FontWeight.w600)),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () {
                        widget.onRemoveAt(index);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${item['name']} removed"), backgroundColor: Colors.redAccent, behavior: SnackBarBehavior.floating, margin: const EdgeInsets.all(12)));
                        setState(() {});
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: const BoxDecoration(color: Color(0xFFFFF3D4), borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text("Total:", style: TextStyle(color: Color(0xFF4B2E05), fontWeight: FontWeight.w600, fontSize: 18)),
                  Text("\$${total.toStringAsFixed(2)}", style: const TextStyle(color: Color(0xFFE38B29), fontWeight: FontWeight.bold, fontSize: 20)),
                ]),
                const SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)), elevation: 6),
                  onPressed: () {
                    widget.onCheckout();
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Order placed! Redirecting to Pickup..."), backgroundColor: Colors.green, behavior: SnackBarBehavior.floating, duration: Duration(seconds: 2)));
                  },
                  child: const Text("Proceed to Checkout", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
