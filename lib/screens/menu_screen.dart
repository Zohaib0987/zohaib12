import 'package:flutter/material.dart';
import 'package:food_fusion/constants/colors.dart';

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
        'image': 'https://plus.unsplash.com/premium_photo-1673590981770-307f61735af8?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OXx8Z3JpbGxlZCUyMGNoaWNrZW4lMjBzYWxhZCUyMDE1NDgzNjUzMjgtOWU4ZTQ0MjliOWUwJTNGYXV0byUzRGZvcm1hdCUyNmZpdCUzRGNyb3AlMjZ3JTNEODAwJTI2cSUzRDgwJ3xlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&q=60&w=600'
      },
      {
        'name': 'Steak & Fries',
        'price': '\$15.00',
        'image': 'https://media.istockphoto.com/id/953646378/photo/grilled-beef-steak-and-potatoes.webp?a=1&b=1&s=612x612&w=0&k=20&c=o4UtoJOR5MeBaZLjx86hm_8146KAOwrw_68adnEXTtM='
      },
      {
        'name': 'Creamy Pasta',
        'price': '\$12.25',
        'image': 'https://images.unsplash.com/photo-1662114725023-7718bff0de8e?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTM4fHxjcmVhbXklMjBwYXN0YSUyMGhkJTIwNGslMjBwaWNzJTIwaW4lMjByZXN0YXVyYW50JTIwcGhvdG8tMTU0ODM2NTMyOC05ZThlNDQyOWI5ZTAlM0ZhdXRvJTNEZm9ybWF0JTI2Zml0JTNEY3JvcCUyNnclM0Q4MDAlMjZxJTNEODB8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=600'
      },
      {
        'name': 'Cheese Pizza',
        'price': '\$10.99',
        'image': 'https://images.unsplash.com/photo-1595378833483-c995dbe4d74f?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8Y2hlZXNlJTIwcGl6emElMjBoZCUyMDRrJTIwcGljcyUyMGluJTIwcmVzdGF1cmFudCUyMHBob3RvLTE1NDgzNjUzMjgtOWU4ZTQ0MjliOWUwJTNGYXV0byUzRGZvcm1hdCUyNmZpdCUzRGNyb3AlMjZ3JTNEODAwJTI2cSUzRDgwfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=600'
      },
      {
        'name': 'Juicy Burger',
        'price': '\$8.75',
        'image': 'https://images.unsplash.com/photo-1687580713658-dc3cc2f3aaae?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Nnx8anVpY3klMjBidXJnZXIlMjBoZCUyMDRrJTIwcGljcyUyMGluJTIwcmVzdGF1cmFudCUyMHBob3RvLTE1NDgzNjUzMjgtOWU4ZTQ0MjliOWUwJTNGYXV0byUzRGZvcm1hdCUyNmZpdCUzRGNyb3AlMjZ3JTNEODAwJTI2cSUzRDgwfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=600'
      },
      {
        'name': 'Chicken Wings',
        'price': '\$9.20',
        'image': 'https://plus.unsplash.com/premium_photo-1664391997303-dab867f07ad4?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjF8fGNoaWNrZW4lMjB3aW5ncyUyMGhkJTIwNGslMjBwaWNzJTIwaW4lMjByZXN0YXVyYW50JTIwcGhvdG8tMTU0ODM2NTMyOC05ZThlNDQyOWI5ZTAlM0ZhdXRvJTNEZm9ybWF0JTI2Zml0JTNEY3JvcCUyNnclM0Q4MDAlMjZxJTNEODB8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=600'
      },
      {
        'name': 'French Fries Basket',
        'price': '\$5.80',
        'image': 'https://images.unsplash.com/photo-1676566399758-51b0d3927d48?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjZ8fGZyZXNoJTIwZnJpZXMlMjBidWNrZXQlMjBoZCUyMDRrJTIwcGljcyUyMGluJTIwcmVzdGF1cmFudCUyMHBob3RvLTE1NDgzNjUzMjgtOWU4ZTQ0MjliOWUwJTNGYXV0byUzRGZvcm1hdCUyNmZpdCUzRGNyb3AlMjZ3JTNEODAwJTI2cSUzRDgwfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=600'
      },
      {
        'name': 'Tacos Supreme',
        'price': '\$11.40',
        'image': 'https://images.unsplash.com/photo-1630914441316-6d95bbd00caf?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTh8fHRhY29zJTIwc3VwcmVtZSUyMGhkJTIwNGslMjBwaWNzfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=600'
      },
      {
        'name': 'Chocolate Cake',
        'price': '\$6.90',
        'image': 'https://images.unsplash.com/photo-1723071895762-c6c65bceba3e?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fGNob2NvbGF0ZSUyMGNha2UlMjBpbiUyMHJlc3RhdXJhbnQlMjBoZCUyMDRrJTIwcGljc3xlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&q=60&w=600'
      },
      {
        'name': 'Fruit Smoothie',
        'price': '\$4.99',
        'image': 'https://media.istockphoto.com/id/1086329804/photo/juice-strawberry-shake-on-the-white-table-in-restaurant-with-blurry-women-and-children.webp?a=1&b=1&s=612x612&w=0&k=20&c=wvdmpRGXWTGlgQLe-lj-aNd4f3I_x1jAKbwf8A8mM84='
      },
    ];

    return Scaffold(
      backgroundColor: creamBackground,

      appBar: AppBar(
        backgroundColor: creamBackground,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Our Menu 🍽️",
          style: TextStyle(
            color: textBrown,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_outlined, color: primaryOrange),
                onPressed: () {
                  Navigator.of(context).maybePop();
                },
              ),

              if (cartCount > 0)
                Positioned(
                  right: 6,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: primaryRed,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$cartCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
              childAspectRatio: 0.68, // ✅ Taller cards for web
            ),

            itemCount: menuItems.length,
            itemBuilder: (context, index) {
              final item = menuItems[index];

              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: shadowOrange,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      flex: 6,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                        child: Image.network(
                          item['image']!,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              Icon(Icons.fastfood, color: primaryOrange, size: 60),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        item['name']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: textBrown,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      item['price']!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: accentOrange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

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
                            backgroundColor: primaryOrange,
                            behavior: SnackBarBehavior.floating,
                            margin: const EdgeInsets.all(12),
                            duration: const Duration(seconds: 2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      },

                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        height: 36,

                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [accentOrange, primaryOrange],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: const Center(
                          child: Text(
                            "Add to Cart",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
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
