import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/food_storage.dart';

class NGOHistoryScreen extends StatelessWidget {
  final String username;
  const NGOHistoryScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    // Show history specific to this NGO
    final userHistory = ngoHistory.where((f) => f.takenBy == username).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Distribution History")),
      body: userHistory.isEmpty
          ? const Center(
              child: Text(
                "No distributions completed yet ✅",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: userHistory.length,
              itemBuilder: (context, index) {
                final donation = userHistory[index];
                return Card(
                  color: Colors.green.withOpacity(0.08),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: donation.distributionImagePath != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              File(donation.distributionImagePath!),
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          )
                        : const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 40,
                          ),
                    title: Text(
                      donation.foodItems,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "Donor: ${donation.donorName}\n"
                      "Quantity: ${donation.quantity}\n"
                      "Delivered by: ${donation.takenBy}\n"
                      "Status: ${donation.status.toUpperCase()}",
                      style: const TextStyle(fontSize: 13, height: 1.3),
                    ),
                    onTap: () {
                      // Optional: could expand to show full proof image
                      if (donation.distributionImagePath != null) {
                        showDialog(
                          context: context,
                          builder: (_) => Dialog(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                File(donation.distributionImagePath!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}
