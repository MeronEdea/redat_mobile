class Employee {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;
  final String address;
  final String religion;
  final String nationality;
  final String subcategoryId;
  final int experienceYears;
  final bool availability;
  final String? profilePicture;
  final double rating;
  final String bio;
  final String? categoryName;
  final String? subcategoryName;
  final String? imageUrl;

  Employee({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.religion,
    required this.nationality,
    required this.subcategoryId,
    required this.experienceYears,
    required this.availability,
    this.profilePicture,
    this.rating = 0.0,
    this.bio = '',
    this.categoryName,
    this.subcategoryName,
    this.imageUrl,
  });

  // Computed property for full name
  String get fullName => '$firstName $lastName';

  // Computed property for experience text
  String get experienceText => '$experienceYears+ years';

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id']?.toString() ?? '',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      address: json['address'] ?? '',
      religion: json['religion'] ?? '',
      nationality: json['nationality'] ?? '',
      subcategoryId: json['subcategory_id']?.toString() ?? '',
      experienceYears: json['experience_years'] ?? 0,
      availability: json['availability'] ?? false,
      profilePicture: json['profile_picture'],
      rating: (json['rating'] ?? 0.0).toDouble(),
      bio: json['bio'] ?? '',
      categoryName: json['category_name'],
      subcategoryName: json['subcategory_name'],
      imageUrl: json['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone_number': phoneNumber,
      'address': address,
      'religion': religion,
      'nationality': nationality,
      'subcategory_id': subcategoryId,
      'experience_years': experienceYears,
      'availability': availability,
      'profile_picture': profilePicture,
      'rating': rating,
      'bio': bio,
      'category_name': categoryName,
      'subcategory_name': subcategoryName,
      'image_url': imageUrl,
    };
  }
} 