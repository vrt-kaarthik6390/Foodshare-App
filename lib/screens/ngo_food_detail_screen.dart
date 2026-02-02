import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_application_1/models/food_storage.dart';

class NGOFoodDetailScreen extends StatefulWidget {
  final FoodDonation donation;
  final String username;

  const NGOFoodDetailScreen({
    super.key,
    required this.donation,
    required this.username,
  });

  @override
  State<NGOFoodDetailScreen> createState() => _NGOFoodDetailScreenState();
}

class _NGOFoodDetailScreenState extends State<NGOFoodDetailScreen> {
  File? _distributionImage;

  Future<void> _pickDistributionImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _distributionImage = File(pickedFile.path);
      });
    }
  }

  // ✅ When NGO marks as distributed, sync across donor and NGO lists
  void _markAsDistributed() {
    setState(() {
      widget.donation.status = "distributed";
      widget.donation.distributionImagePath = _distributionImage?.path;
    });

    // Update this donation everywhere in memory
    for (var donation in foodDonations) {
      if (donation == widget.donation) {
        donation.status = "distributed";
        donation.distributionImagePath = _distributionImage?.path;
      }
    }

    // Add to NGO history if not already
    if (!ngoHistory.contains(widget.donation)) {
      ngoHistory.add(widget.donation);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Food marked as distributed ✅"),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  // ✅ Allow NGO to cancel their promise
  void _cancelPromise() {
    setState(() {
      widget.donation.status = "available";
      widget.donation.takenBy = null;
      widget.donation.distributionImagePath = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Promise cancelled ❌"),
        backgroundColor: Colors.redAccent,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final donation = widget.donation;
    return Scaffold(
      appBar: AppBar(title: const Text("Donation Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (donation.imagePath != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(donation.imagePath!),
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 20),
            Text(
              donation.foodItems,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Quantity: ${donation.quantity}\n"
              "Prepared: ${donation.preparedTime}\n"
              "Usable Until: ${donation.expiryTime}\n"
              "Donor: ${donation.donorName}\n"
              "Address: ${donation.donorAddress}\n"
              "Status: ${donation.status}\n"
              "${donation.takenBy != null ? "Taken by: ${donation.takenBy}" : ""}",
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
            const SizedBox(height: 30),
            if (donation.status == "promised" &&
                donation.takenBy == widget.username) ...[
              const Text(
                "Upload proof of distribution (optional)",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: _pickDistributionImage,
                child: Container(
                  height: 160,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green.withOpacity(0.4)),
                  ),
                  child: _distributionImage == null
                      ? const Center(
                          child: Text(
                            "Tap to upload distribution photo",
                            style: TextStyle(color: Colors.green),
                          ),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            _distributionImage!,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: _markAsDistributed,
                icon: const Icon(
                  Icons.check_circle_outline,
                  color: Colors.white,
                ),
                label: const Text(
                  "Mark as Distributed",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: _cancelPromise,
                icon: const Icon(Icons.cancel, color: Colors.white),
                label: const Text(
                  "Cancel Promise",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
