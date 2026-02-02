import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About Food Share")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Center(
                child: Icon(
                  Icons.fastfood_rounded,
                  size: 80,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "About the App",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Food Share is a simple and efficient app designed to bridge the gap between food donors and NGOs. "
                "Donors can post leftover or excess food details, and NGOs can view, collect, and mark donations as distributed. "
                "This app was built to promote food sustainability and help reduce food wastage.",
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 25),
              const Text(
                "Developed By",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              const Text(
                "Keerthivasa Krishna A",
                style: TextStyle(fontSize: 17),
              ),
              const Text(
                "Email: keerthivasakrishna@gmail.com",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 25),
              const Text(
                "Powered By",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              const Text(
                "• Flutter (Frontend UI Framework)\n"
                "• Dart (Programming Language)\n"
                "• ChatGPT (Assistant for Development Support)",
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 25),
              const Text(
                "Feedback",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              const Text(
                "For suggestions or feedback, please contact me via email.",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 40),
              Center(
                child: Text(
                  "Made with ❤️ using Flutter & ChatGPT",
                  style: TextStyle(fontSize: 15, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
