import 'package:flutter/material.dart';
import 'package:food_fusion/constants/colors.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController feedbackController = TextEditingController();
  double rating = 0;

  void submitFeedback() {
    if (nameController.text.isEmpty || feedbackController.text.isEmpty || rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Please fill all fields and give a rating ⭐"),
          backgroundColor: primaryRed,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            "Thank you ${nameController.text}! Your feedback has been submitted successfully 💬"),
        backgroundColor: accentOrange,
      ),
    );

    nameController.clear();
    feedbackController.clear();
    setState(() => rating = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBackground,

      appBar: AppBar(
        backgroundColor: primaryOrange,
        centerTitle: true,
        title: const Text(
          "Feedback 📝",
          style: TextStyle(color: textBrown, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 20),
            const Text(
              "We’d love to hear from you!",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textBrown,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Your Name",
                prefixIcon: const Icon(Icons.person, color: primaryOrange),
                filled: true,
                fillColor: creamBackground,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Your Rating:",
              style: TextStyle(
                color: brownDark,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  icon: Icon(
                    index < rating ? Icons.star : Icons.star_border,
                    color: primaryOrange,
                    size: 30,
                  ),
                  onPressed: () => setState(() => rating = index + 1),
                );
              }),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: feedbackController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: "Write your feedback here...",
                alignLabelWithHint: true,
                filled: true,
                fillColor: creamBackground,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryOrange,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              ),
              onPressed: submitFeedback,
              child: const Text(
                "Submit Feedback ✅",
                style: TextStyle(color: textBrown, fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
