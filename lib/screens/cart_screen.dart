import 'package:flutter/material.dart';
import 'package:food_fusion/constants/colors.dart';
import 'package:food_fusion/services/api_service.dart';

class CartScreen extends StatefulWidget {
  final List<Map<String, String>> cartItems;
  final Function(int) onRemoveAt;
  final VoidCallback onCheckout;

  const CartScreen({
    super.key,
    required this.cartItems,
    required this.onRemoveAt,
    required this.onCheckout,
  });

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
      backgroundColor: creamBackground,
      appBar: AppBar(
        backgroundColor: creamBackground,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Your Cart 🛒",
          style: TextStyle(color: textBrown, fontWeight: FontWeight.bold),
        ),
      ),
      body: widget.cartItems.isEmpty
          ? const Center(child: Text("Your cart is empty 😢"))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];
                return ListTile(
                  leading: Image.network(item['image'] ?? ''),
                  title: Text(item['name'] ?? ''),
                  subtitle: Text(item['price'] ?? ''),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                    onPressed: () {
                      widget.onRemoveAt(index);
                      setState(() {});
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total:", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("\$${total.toStringAsFixed(2)}",
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () async {
                    final success = await ApiService.placeOrder(
                        cartItems: widget.cartItems, total: total);

                    if (success) {
                      widget.onCheckout();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Order placed successfully ✅"),
                            backgroundColor: Colors.green),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Order failed ❌"),
                            backgroundColor: Colors.red),
                      );
                    }
                  },
                  child: const Text("Proceed to Checkout"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
