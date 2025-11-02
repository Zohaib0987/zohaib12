import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> events = [
      {
        'title': 'Live Music Night',
        'date': 'Saturday, Nov 2',
        'image': 'https://images.unsplash.com/photo-1519677100203-a0e668c92439?auto=format&fit=crop&w=1000&q=80',
        'description': 'Enjoy an evening of soulful live music with delicious dinner specials.',
      },
      {
        'title': 'Family Buffet Sunday',
        'date': 'Sunday, Nov 3',
        'image':'https://media.istockphoto.com/id/1167105308/photo/latin-american-loving-couple-with-their-kids-serving-food-from-banquet-at-a-luxury-hotel.webp?a=1&b=1&s=612x612&w=0&k=20&c=i95iOMrgBhFQc37JSGzaH0zGh4K1S8fsSaBu1MKyZvU=',
        'description': 'A delightful all-you-can-eat family buffet with continental favorites.',
      },
      {
        'title': "Chef's Special Night",
        'date': 'Friday, Nov 8',
        'image': 'https://media.istockphoto.com/id/1072131572/photo/professional-chef-at-work.webp?a=1&b=1&s=612x612&w=0&k=20&c=dNlWmRCzC7Z1SmbCHeg2T99iLUHOcxKDIjLARPhE72c=',
        'description': 'Exclusive dishes crafted by our head chef for one night only!',
      },
      {
        'title': "Couple's Dinner Evening",
        'date': 'Wednesday, Nov 13',
        'image': 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1000&q=80',
        'description': 'Romantic candlelight dinner with complimentary dessert for couples.',
      },
      {
        'title': 'Food Tasting Festival',
        'date': 'Sunday, Nov 17',
        'image': 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1000&q=80',
        'description': 'Explore new dishes, meet our chefs, and enjoy a vibrant food experience.',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  "Upcoming Events 🎉",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade700,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  "Join us for exciting nights filled with fun, food, and entertainment!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF4B2E05),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Column(
                children: List.generate(events.length, (index) {
                  final event = events[index];
                  return FadeInUp(
                    delay: Duration(milliseconds: 100 * index),
                    duration: const Duration(milliseconds: 600),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.orange.withOpacity(0.2),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                            child: Image.network(
                              event['image']!,
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: 180,
                                  color: Colors.orange.shade50,
                                  child: const Center(
                                    child: Icon(Icons.broken_image, color: Colors.orange, size: 40),
                                  ),
                                );
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  event['title']!,
                                  style: const TextStyle(
                                    color: Color(0xFF4B2E05),
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  event['date']!,
                                  style: const TextStyle(
                                    color: Color(0xFFE38B29),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  event['description']!,
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    height: 1.4,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Center(
                                  child: ElevatedButton.icon(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFFF9800),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                                      elevation: 3,
                                    ),
                                    icon: const Icon(Icons.event_available, color: Colors.white),
                                    label: const Text(
                                      "Book Now",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
