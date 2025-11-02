import 'package:flutter/material.dart';

typedef AddToCartCallback = void Function(Map<String, String> item);

class MenuScreen extends StatelessWidget {
  final AddToCartCallback onAddToCart;
  final int cartCount;

  const MenuScreen({super.key, required this.onAddToCart, required this.cartCount});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> menuItems = [
      {
        'name': 'Grilled Chicken Salad',
        'price': '\$9.50',
        'image': 'https://images.unsplash.com/photo-1604908177097-33c5ab9f7a50?auto=format&fit=crop&w=800&q=80'
      },
      {
        'name': 'Steak & Fries',
        'price': '\$15.00',
        'image': 'https://images.unsplash.com/photo-1555992336-03a23c6b1d7e?auto=format&fit=crop&w=800&q=80'
      },
      {
        'name': 'Creamy Pasta',
        'price': '\$12.25',
        'image': 'https://images.unsplash.com/photo-1504754524776-8f4f37790ca0?auto=format&fit=crop&w=800&q=80'
      },
      {
        'name': 'Cheese Pizza',
        'price': '\$10.99',
        'image': 'https://images.unsplash.com/photo-1548365328-9e8e4429b9e0?auto=format&fit=crop&w=800&q=80'
      },
      {
        'name': 'Juicy Burger',
        'price': '\$8.75',
        'image': 'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=80'
      },
      {
        'name': 'Chicken Wings',
        'price': '\$9.20',
        'image': 'https://images.unsplash.com/photo-1627308595229-7830a5c91f9f?auto=format&fit=crop&w=800&q=80'
      },
      {
        'name': 'French Fries Basket',
        'price': '\$5.80',
        'image': 'https://images.unsplash.com/photo-1541592106381-f3e06cc4b9c7?auto=format&fit=crop&w=800&q=80'
      },
      {
        'name': 'Tacos Supreme',
        'price': '\$11.40',
        'image': 'https://images.unsplash.com/photo-1601924928376-3ec3a2c35689?auto=format&fit=crop&w=800&q=80'
      },
      {
        'name': 'Chocolate Cake',
        'price': '\$6.90',
        'image': 'https://images.unsplash.com/photo-1601972599720-3701d6d5b6d5?auto=format&fit=crop&w=800&q=80'
      },
      {
        'name': 'Fruit Smoothie',
        'price': '\$4.99',
        'image': 'https://images.unsplash.com/photo-1626808642875-0aa545482dfb?auto=format&fit=crop&w=800&q=80'
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8E7),
        elevation: 0,
        centerTitle: true,
        title: const Text("Our Menu 🍽️", style: TextStyle(color: Color(0xFF4B2E05), fontWeight: FontWeight.bold)),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.orange),
                onPressed: () {
                  // go to Cart tab by popping current push if present, or using Navigator (main has bottom nav)
                  Navigator.of(context).maybePop();
                },
              ),
              if (cartCount > 0)
                Positioned(
                  right: 6,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle),
                    child: Text('$cartCount', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.75,
            ),
            itemCount: menuItems.length,
            itemBuilder: (context, index) {
              final item = menuItems[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [BoxShadow(color: const Color.fromRGBO(255, 152, 0, 0.15), blurRadius: 10, offset: const Offset(0, 4))],
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                      child: Image.network(
                        item['image']!,
                        height: 110,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(Icons.fastfood, color: Colors.orange, size: 60),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(item['name']!, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF4B2E05), fontWeight: FontWeight.w600)),
                    ),
                    const SizedBox(height: 6),
                    Text(item['price']!, style: const TextStyle(color: Color(0xFFE38B29), fontWeight: FontWeight.bold)),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        onAddToCart(item);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Row(
                              children: [
                                const Icon(Icons.check_circle, color: Colors.white),
                                const SizedBox(width: 10),
                                Expanded(child: Text("${item['name']} added to cart")),
                              ],
                            ),
                            backgroundColor: Colors.orangeAccent,
                            behavior: SnackBarBehavior.floating,
                            margin: const EdgeInsets.all(12),
                            duration: const Duration(seconds: 2),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        height: 36,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [Color(0xFFFFB74D), Color(0xFFFF9800)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(child: Text("Add to Cart", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
