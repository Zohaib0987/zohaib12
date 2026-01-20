import 'package:flutter/material.dart';
import 'package:food_fusion/constants/colors.dart';
import 'package:food_fusion/screens/receipt_screen.dart';

class ReservationScreen extends StatefulWidget {
  const ReservationScreen({super.key});

  @override
  State<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends State<ReservationScreen> {
  DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay selectedTime = const TimeOfDay(hour: 19, minute: 0);
  int guests = 2;

  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  Future<void> pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null) setState(() => selectedTime = picked);
  }

  void confirmReservation() {
    if (nameController.text.isEmpty || phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReceiptScreen(
          name: nameController.text,
          phone: phoneController.text,
          date: selectedDate,
          time: selectedTime,
          guests: guests,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBackground,
      appBar: AppBar(
        title: const Text(
          "Reserve a Table 🍽️",
          style: TextStyle(color: textBrown),
        ),
        centerTitle: true,
        backgroundColor: primaryOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            // Date
            const Text("Select Date:", style: TextStyle(fontWeight: FontWeight.bold, color: textBrown)),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentOrange,
                foregroundColor: Colors.white,
              ),
              onPressed: pickDate,
              child: Text("${selectedDate.day}/${selectedDate.month}/${selectedDate.year}"),
            ),
            const SizedBox(height: 16),

            // Time
            const Text("Select Time:", style: TextStyle(fontWeight: FontWeight.bold, color: textBrown)),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentOrange,
                foregroundColor: Colors.white,
              ),
              onPressed: pickTime,
              child: Text(selectedTime.format(context)),
            ),
            const SizedBox(height: 16),

            const Text("Number of Guests:", style: TextStyle(fontWeight: FontWeight.bold, color: textBrown)),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (guests > 1) setState(() => guests--);
                  },
                  icon: const Icon(Icons.remove, color: textBrown),
                ),
                Text("$guests", style: const TextStyle(color: textBrown)),
                IconButton(
                  onPressed: () {
                    if (guests < 10) setState(() => guests++);
                  },
                  icon: const Icon(Icons.add, color: textBrown),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Full Name",
                labelStyle: TextStyle(color: textBrown),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: "Contact Number",
                labelStyle: TextStyle(color: textBrown),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryOrange,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: confirmReservation,
              child: const Text(
                "Confirm Reservation ✅",
                style: TextStyle(color: textBrown, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
