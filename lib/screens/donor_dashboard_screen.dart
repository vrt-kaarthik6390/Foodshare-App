import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/food_storage.dart';
import 'package:flutter_application_1/screens/post_food_screen.dart';
import 'package:flutter_application_1/screens/role_selection_screen.dart';

class DonorDashboardScreen extends StatefulWidget {
  final String donorName;
  final String donorPhone;

  const DonorDashboardScreen({
    super.key,
    required this.donorName,
    required this.donorPhone,
  });

  @override
  State<DonorDashboardScreen> createState() => _DonorDashboardScreenState();
}

class _DonorDashboardScreenState extends State<DonorDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final donorFoods = foodDonations
        .where(
          (f) =>
              f.donorName == widget.donorName &&
              f.donorPhone == widget.donorPhone,
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Donations"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: () {
              // Simple direct logout — no confirmation popup
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green.shade600,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PostFoodScreen(
                donorName: widget.donorName,
                donorPhone: widget.donorPhone,
                donorAddress: "",
              ),
            ),
          );
          setState(() {});
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: donorFoods.isEmpty
          ? const Center(
              child: Text(
                "You haven't made any donations yet 🍱\nTap + to add one!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: donorFoods.length,
              itemBuilder: (context, index) {
                final donation = donorFoods[index];
                Color cardColor;
                String statusLabel;

                switch (donation.status) {
                  case "promised":
                    cardColor = Colors.orange.withOpacity(0.1);
                    statusLabel = "Promised for Pickup";
                    break;
                  case "distributed":
                    cardColor = Colors.green.withOpacity(0.1);
                    statusLabel = "Delivered ✅";
                    break;
                  default:
                    cardColor = Colors.white;
                    statusLabel = "Available";
                }

                return Card(
                  color: cardColor,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: donation.imagePath != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              File(donation.imagePath!),
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          )
                        : const Icon(
                            Icons.fastfood_rounded,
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
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Quantity: ${donation.quantity}\n"
                          "Pickup Address: ${donation.donorAddress}\n"
                          "Status: $statusLabel\n"
                          "${donation.takenBy != null ? "Handled by: ${donation.takenBy}" : ""}",
                          style: const TextStyle(fontSize: 13, height: 1.4),
                        ),
                        if (donation.distributionImagePath != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(
                                File(donation.distributionImagePath!),
                                height: 150,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                      ],
                    ),
                    trailing:
                        (donation.status == "available" ||
                            donation.status == "promised")
                        ? IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            tooltip: "Cancel Donation",
                            onPressed: () {
                              setState(() {
                                foodDonations.remove(donation);
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "${donation.foodItems} removed successfully.",
                                  ),
                                  backgroundColor: Colors.redAccent,
                                ),
                              );
                            },
                          )
                        : null,
                  ),
                );
              },
            ),
    );
  }
}
