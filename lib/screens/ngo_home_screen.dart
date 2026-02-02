import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/food_storage.dart';
import 'package:flutter_application_1/screens/role_selection_screen.dart';
import 'package:flutter_application_1/screens/ngo_food_detail_screen.dart';
import 'package:flutter_application_1/screens/ngo_history_screen.dart';

// Temporary storage for distributed (history) items

class NGOHomeScreen extends StatefulWidget {
  final String username;
  const NGOHomeScreen({super.key, required this.username});

  @override
  State<NGOHomeScreen> createState() => _NGOHomeScreenState();
}

class _NGOHomeScreenState extends State<NGOHomeScreen> {
  @override
  Widget build(BuildContext context) {
    // Only show active (not distributed) donations
    final activeDonations = foodDonations
        .where((donation) => donation.status != "distributed")
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Active Donations"),
        actions: [
          IconButton(
            tooltip: "Refresh",
            icon: const Icon(Icons.refresh, color: Colors.green),
            onPressed: () {
              setState(() {});
            },
          ),
          IconButton(
            tooltip: "View History",
            icon: const Icon(Icons.history, color: Colors.orange),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      NGOHistoryScreen(username: widget.username),
                ),
              );
            },
          ),
          IconButton(
            tooltip: "Logout",
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const RoleSelectionScreen(),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: activeDonations.isEmpty
          ? const Center(
              child: Text(
                "No active food donations 🍱",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: activeDonations.length,
              itemBuilder: (context, index) {
                final donation = activeDonations[index];

                final bool isTakenByThisNGO =
                    donation.status == "promised" &&
                    donation.takenBy == widget.username;
                final bool isTakenByAnotherNGO =
                    donation.status == "promised" &&
                    donation.takenBy != widget.username;

                return Card(
                  color: isTakenByThisNGO
                      ? Colors.green.withOpacity(0.08)
                      : isTakenByAnotherNGO
                      ? Colors.grey.withOpacity(0.3)
                      : Colors.white,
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
                    subtitle: Text(
                      "${donation.quantity}\n"
                      "Prepared: ${donation.preparedTime}\n"
                      "Expires: ${donation.expiryTime}\n"
                      "Donor: ${donation.donorName}\n"
                      "${donation.donorAddress}\n"
                      "${donation.status == "promised" ? "Taken by: ${donation.takenBy}" : ""}",
                      style: const TextStyle(fontSize: 13, height: 1.3),
                    ),
                    isThreeLine: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NGOFoodDetailScreen(
                            donation: donation,
                            username: widget.username,
                          ),
                        ),
                      ).then((_) => setState(() {}));
                    },
                    trailing: _buildActionButton(donation, isTakenByThisNGO),
                  ),
                );
              },
            ),
    );
  }

  /// Builds the correct action button
  Widget _buildActionButton(FoodDonation donation, bool isTakenByThisNGO) {
    if (donation.status == "available") {
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green.shade600,
          padding: const EdgeInsets.symmetric(horizontal: 10),
        ),
        onPressed: () {
          setState(() {
            donation.status = "promised";
            donation.takenBy = widget.username;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "You have promised to collect ${donation.foodItems}.",
              ),
            ),
          );
        },
        child: const Text("Take Food"),
      );
    } else if (isTakenByThisNGO) {
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          padding: const EdgeInsets.symmetric(horizontal: 10),
        ),
        onPressed: () {
          setState(() {
            donation.status = "available";
            donation.takenBy = null;
          });
        },
        child: const Text("Cancel"),
      );
    } else {
      return const SizedBox(); // hide for other NGOs
    }
  }
}
