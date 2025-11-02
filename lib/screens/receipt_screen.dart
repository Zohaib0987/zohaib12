import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'reservation_screen.dart';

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
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        centerTitle: true,
        title: const Text(
          "Reservation Receipt 🧾",
          style: TextStyle( color: Colors.black45,fontWeight: FontWeight.bold),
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
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.brown,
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
                backgroundColor: Colors.orangeAccent,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("🔙 Back to Reservation",
                style: TextStyle(color: Colors.black45,),
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ReservationScreen()),
                );
              },
              child: const Text("🆕 Make Another Reservation",
              style: TextStyle(color: Colors.black45,),),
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
          Text(title,
              style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF4B2E05),
                  fontWeight: FontWeight.bold)),
          Flexible(
            child: Text(value,
                textAlign: TextAlign.right,
                style: const TextStyle(fontSize: 16, color: Colors.brown)),
          ),
        ],
      ),
    );
  }
}
