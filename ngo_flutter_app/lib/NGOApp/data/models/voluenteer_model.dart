class VolunteerModel {
  final String? id;
  final String name;
  final String email;
  final String phone;
  final String city; // ✅ Add this
  final DateTime createdAt;

  VolunteerModel({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.city, // ✅ Add this
    required this.createdAt,
  });

  /// Convert model to Firestore-friendly Map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'city': city, // ✅ Add this
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create model from Firestore Map
  factory VolunteerModel.fromMap(Map<String, dynamic> map, String docId) {
    return VolunteerModel(
      id: docId,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      city: map['city'] ?? '', // ✅ Add this
      createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
    );
  }
}
