import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'reservation_screen.dart';
import 'package:food_fusion/constants/colors.dart';


class ReceiptScreen extends StatelessWidget {
  final String name;
  final String phone;
  final DateTime date;
  final TimeOfDay time;
  final int guests;

  const ReceiptScreen({
    super.key,
    required this.name,
    required this.phone,
    required this.date,
    required this.time,
    required this.guests,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('EEE, MMM d, yyyy').format(date);
    final formattedTime = time.format(context);

    return Scaffold(
      backgroundColor: creamBackground,
      appBar: AppBar(
        backgroundColor: accentOrange,
        centerTitle: true,
        title: Text(
          "Reservation Receipt 🧾",
          style: TextStyle(color: brownLight, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Center(
              child: Text(
                "Thank you for reserving with Food Fusion!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: brownDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 30),
            infoRow("👤 Name:", name),
            infoRow("📞 Contact:", phone),
            infoRow("📅 Date:", formattedDate),
            infoRow("🕒 Time:", formattedTime),
            infoRow("👥 Guests:", "$guests"),
            const SizedBox(height: 50),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentOrange,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "🔙 Back to Reservation",
                style: TextStyle(color: brownDark),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentOrange,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ReservationScreen()),
                );
              },
              child: Text(
                "🆕 Make Another Reservation",
                style: TextStyle(color: brownDark),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: 16,
                color: brownDark,
                fontWeight: FontWeight.bold),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 16,
                color: textBrown,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
