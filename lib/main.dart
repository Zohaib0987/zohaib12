import 'package:flutter/material.dart';
import 'package:food_fusion/screens/home_screen.dart';
import 'package:food_fusion/screens/menu_screen.dart';
import 'package:food_fusion/screens/events_screen.dart';
import 'package:food_fusion/screens/cart_screen.dart';
import 'package:food_fusion/screens/pickup_screen.dart';
import 'package:food_fusion/screens/reservation_screen.dart';
import 'package:food_fusion/screens/receipt_screen.dart';
import 'package:food_fusion/screens/feedback_screen.dart';
import 'package:food_fusion/widgets/navbar.dart';
import 'package:food_fusion/constants/colors.dart';

void main() {
  runApp(const FoodFusionApp());
}

class FoodFusionApp extends StatefulWidget {
  const FoodFusionApp({super.key});

  @override
  State<FoodFusionApp> createState() => _FoodFusionAppState();
}

class _FoodFusionAppState extends State<FoodFusionApp> {
  int _selectedIndex = 0;

  final List<Map<String, String>> _cartItems = [];

  void _onTabSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  void _addToCart(Map<String, String> item) {
    setState(() => _cartItems.add(item));
  }

  void _removeFromCartAt(int idx) {
    if (idx >= 0 && idx < _cartItems.length) {
      setState(() => _cartItems.removeAt(idx));
    }
  }

  void _clearCart() {
    setState(() => _cartItems.clear());
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const HomeScreen(),
      MenuScreen(onAddToCart: _addToCart, cartCount: _cartItems.length),
      const EventsScreen(),
      CartScreen(
        cartItems: _cartItems,
        onRemoveAt: _removeFromCartAt,
        onCheckout: () {
          _clearCart();
          setState(() => _selectedIndex = 4);
        },
      ),
      PickupScreen(orderItems: _cartItems),
      const ReservationScreen(),
      ReceiptScreen(
        name: 'Guest',
        phone: '0000000000',
        date: DateTime.now(),
        time: const TimeOfDay(hour: 19, minute: 0),
        guests: 2,
      ),
      const FeedbackScreen(),
    ];

    return MaterialApp(
      title: 'Food Fusion',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: creamBackground,
        primaryColor: primaryOrange,

        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryOrange,
          primary: primaryOrange,
          secondary: accentOrange,
          surface: creamBackground,
          error: brownDark,
          brightness: Brightness.light,
        ),
      ),

      home: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: NavBar(
            selectedIndex: _selectedIndex,
            onTabSelected: _onTabSelected,
            cartCount: _cartItems.length,
          ),
        ),
        body: pages[_selectedIndex],
      ),
    );
  }
}
