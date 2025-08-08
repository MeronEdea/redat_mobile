class Review {
  final String id;
  final String bookingId;
  final String userId;
  final String employeeId;
  final double rating;
  final String comments;
  final DateTime reviewDate;
  final String? userName;
  final String? employeeName;

  Review({
    required this.id,
    required this.bookingId,
    required this.userId,
    required this.employeeId,
    required this.rating,
    required this.comments,
    required this.reviewDate,
    this.userName,
    this.employeeName,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id']?.toString() ?? '',
      bookingId: json['booking_id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      employeeId: json['employee_id']?.toString() ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      comments: json['comments'] ?? '',
      reviewDate: DateTime.tryParse(json['review_date'] ?? '') ?? DateTime.now(),
      userName: json['user_name'],
      employeeName: json['employee_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'booking_id': bookingId,
      'user_id': userId,
      'employee_id': employeeId,
      'rating': rating,
      'comments': comments,
      'review_date': reviewDate.toIso8601String(),
      'user_name': userName,
      'employee_name': employeeName,
    };
  }
} 