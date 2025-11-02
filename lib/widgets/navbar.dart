import 'package:flutter/material.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;
  final int cartCount;

  const NavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    this.cartCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    final labels = [
      'Home',
      'Menu',
      'Events',
      'Cart',
      'Pickup',
      'Reservation',
      'Receipt',
      'Feedback',
    ];
    final icons = [
      Icons.home,
      Icons.restaurant_menu,
      Icons.event,
      Icons.shopping_cart_outlined,
      Icons.delivery_dining,
      Icons.book_online,
      Icons.receipt_long,
      Icons.feedback_outlined,
    ];

    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFFFFF8E7),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: List.generate(labels.length, (index) {
              final isSelected = index == selectedIndex;
              return GestureDetector(
                onTap: () => onTabSelected(index),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? const LinearGradient(
                        colors: [Color(0xFFFFB74D), Color(0xFFFF9800)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight)
                        : null,
                    color: isSelected ? null : const Color(0xFFFFF3D4),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: isSelected ? Colors.orangeAccent : const Color(0xFFE0B76E),
                      width: 1.2,
                    ),
                    boxShadow: isSelected
                        ? [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      )
                    ]
                        : [],
                  ),
                  child: Row(
                    children: [
                      Stack(
                        children: [
                          Icon(icons[index], size: 18, color: isSelected ? Colors.white : const Color(0xFF9C6B1A)),
                          if (labels[index] == 'Cart' && cartCount > 0)
                            Positioned(
                              right: -8,
                              top: -6,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Colors.redAccent,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '$cartCount',
                                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      Text(
                        labels[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : const Color(0xFF9C6B1A),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}
