import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:flutter_application_1/models/food_storage.dart';

class PostFoodScreen extends StatefulWidget {
  final String donorName;
  final String donorPhone;
  final String donorAddress;

  const PostFoodScreen({
    super.key,
    required this.donorName,
    required this.donorPhone,
    required this.donorAddress,
  });

  @override
  State<PostFoodScreen> createState() => _PostFoodScreenState();
}

class _PostFoodScreenState extends State<PostFoodScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _foodItemController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  String? _preparedTime;
  String? _expiryTime;
  File? _imageFile;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  Future<void> _selectDateTime({required bool isPreparedTime}) async {
    final now = DateTime.now();

    // Pick date
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now.subtract(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 3)),
    );

    if (pickedDate == null) return;

    // Pick time
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime == null) return;

    final DateTime combined = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    final formatted = DateFormat('MMM d, yyyy – h:mm a').format(combined);

    setState(() {
      if (isPreparedTime) {
        _preparedTime = formatted;
      } else {
        _expiryTime = formatted;
      }
    });
  }

  void _postDonation() {
    if (_formKey.currentState!.validate()) {
      if (_preparedTime == null || _expiryTime == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please select both prepared and usable times!"),
            backgroundColor: Colors.redAccent,
          ),
        );
        return;
      }

      final newDonation = FoodDonation(
        donorName: widget.donorName,
        donorPhone: widget.donorPhone,
        donorAddress: _addressController.text,
        foodItems: _foodItemController.text,
        quantity: _quantityController.text,
        preparedTime: _preparedTime!,
        expiryTime: _expiryTime!,
        imagePath: _imageFile?.path,
        status: "available",
      );

      foodDonations.add(newDonation);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Donation posted successfully! 🎉"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Post New Donation")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 10),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green.withOpacity(0.4)),
                  ),
                  child: _imageFile == null
                      ? const Center(
                          child: Text(
                            "Tap to upload food image",
                            style: TextStyle(color: Colors.green),
                          ),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            _imageFile!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _foodItemController,
                decoration: const InputDecoration(
                  labelText: "Food Item(s)",
                  prefixIcon: Icon(Icons.fastfood_rounded),
                ),
                validator: (value) =>
                    (value == null || value.isEmpty) ? "Enter food item" : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _quantityController,
                decoration: const InputDecoration(
                  labelText: "Quantity",
                  prefixIcon: Icon(Icons.shopping_bag_outlined),
                ),
                validator: (value) =>
                    (value == null || value.isEmpty) ? "Enter quantity" : null,
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: () => _selectDateTime(isPreparedTime: true),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: "Prepared Date & Time",
                    prefixIcon: Icon(Icons.access_time_rounded),
                  ),
                  child: Text(
                    _preparedTime ?? "Tap to select",
                    style: TextStyle(
                      color: _preparedTime == null
                          ? Colors.black54
                          : Colors.black,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: () => _selectDateTime(isPreparedTime: false),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: "Usable Until (Expiry)",
                    prefixIcon: Icon(Icons.timer_off_rounded),
                  ),
                  child: Text(
                    _expiryTime ?? "Tap to select",
                    style: TextStyle(
                      color: _expiryTime == null
                          ? Colors.black54
                          : Colors.black,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(
                  labelText: "Pickup Address",
                  prefixIcon: Icon(Icons.location_on_rounded),
                ),
                maxLines: 2,
                validator: (value) =>
                    (value == null || value.isEmpty) ? "Enter address" : null,
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: _postDonation,
                icon: const Icon(
                  Icons.check_circle_outline,
                  color: Colors.white,
                ),
                label: const Text(
                  "Post Donation",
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
