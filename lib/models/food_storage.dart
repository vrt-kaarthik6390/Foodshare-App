class FoodDonation {
  final String donorName;
  final String donorPhone;
  final String donorAddress;
  final String foodItems;
  final String quantity;
  final String preparedTime;
  final String expiryTime;
  final String? imagePath;
  String status; // "available", "promised", "distributed"
  String? takenBy; // NGO username
  String? distributionImagePath; // proof photo when distributed

  FoodDonation({
    required this.donorName,
    required this.donorPhone,
    required this.donorAddress,
    required this.foodItems,
    required this.quantity,
    required this.preparedTime,
    required this.expiryTime,
    this.imagePath,
    this.status = "available",
    this.takenBy,
    this.distributionImagePath,
  });
}

List<FoodDonation> foodDonations = [];
List<FoodDonation> ngoHistory = [];

// Store registered donors (for login)
class Donor {
  final String name;
  final String phone;

  Donor({required this.name, required this.phone});
}

List<Donor> registeredDonors = [];
