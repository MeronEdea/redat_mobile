class Booking {
  final String id;
  final String employeeId;
  final String userId;
  final DateTime bookingDate;
  final String bookingTime;
  final int durationHours;
  final String status; // confirmed, completed, cancelled
  final double amount;
  final String? employeeName;
  final String? employeeImage;

  Booking({
    required this.id,
    required this.employeeId,
    required this.userId,
    required this.bookingDate,
    required this.bookingTime,
    required this.durationHours,
    required this.status,
    required this.amount,
    this.employeeName,
    this.employeeImage,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id']?.toString() ?? '',
      employeeId: json['employee_id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      bookingDate: DateTime.tryParse(json['booking_date'] ?? '') ?? DateTime.now(),
      bookingTime: json['booking_time'] ?? '',
      durationHours: json['duration_hours'] ?? 0,
      status: json['status'] ?? 'pending',
      amount: (json['amount'] ?? 0.0).toDouble(),
      employeeName: json['employee_name'],
      employeeImage: json['employee_image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employee_id': employeeId,
      'user_id': userId,
      'booking_date': bookingDate.toIso8601String(),
      'booking_time': bookingTime,
      'duration_hours': durationHours,
      'status': status,
      'amount': amount,
      'employee_name': employeeName,
      'employee_image': employeeImage,
    };
  }

  bool get isConfirmed => status == 'confirmed';
  bool get isCompleted => status == 'completed';
  bool get isCancelled => status == 'cancelled';
  bool get isPending => status == 'pending';
} 