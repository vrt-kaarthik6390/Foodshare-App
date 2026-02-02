import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/donor_dashboard_screen.dart';
import 'package:flutter_application_1/models/food_storage.dart';

class DonorLoginScreen extends StatefulWidget {
  const DonorLoginScreen({super.key});

  @override
  State<DonorLoginScreen> createState() => _DonorLoginScreenState();
}

class _DonorLoginScreenState extends State<DonorLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Donor Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Text(
                "Welcome back! Please log in to manage your donations.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 30),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Full Name",
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) =>
                    (value == null || value.isEmpty) ? "Enter your name" : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(
                  labelText: "Phone Number",
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter your phone number";
                  }
                  if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                    return "Enter a valid 10-digit number";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final phone = _phoneController.text;
                    final name = _nameController.text;

                    final existingDonor = registeredDonors
                        .where((d) => d.phone == phone)
                        .toList();

                    // If donor exists, just log them in again
                    if (existingDonor.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DonorDashboardScreen(
                            donorName: existingDonor.first.name,
                            donorPhone: existingDonor.first.phone,
                          ),
                        ),
                      );
                      return;
                    }

                    // Otherwise, register new donor
                    registeredDonors.add(
                      Donor(name: name.trim(), phone: phone.trim()),
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DonorDashboardScreen(
                          donorName: name.trim(),
                          donorPhone: phone.trim(),
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Login / Continue",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
