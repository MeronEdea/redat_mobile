import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:redat_mobile/core/constants/app_constants.dart';
import 'package:redat_mobile/features/category/model/category.dart';
import 'package:redat_mobile/features/category/model/subcategory.dart';
import 'package:redat_mobile/features/employee/model/employee.dart';
import 'package:redat_mobile/features/booking/model/booking.dart';
import 'package:redat_mobile/features/review/model/review.dart';

class ApiService {
  
  // Headers for API requests
  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    // Add authorization header if needed
    // 'Authorization': 'Bearer $token',
  };

  // Categories
  static Future<List<Category>> getCategories() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/categories'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body)['data'] ?? [];
        return data.map((json) => Category.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load categories');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Subcategories by category
  static Future<List<Subcategory>> getSubcategoriesByCategory(String categoryId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/categories/$categoryId/subcategories'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body)['data'] ?? [];
        return data.map((json) => Subcategory.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load subcategories');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Employees by subcategory
  static Future<List<Employee>> getEmployeesBySubcategory(String subcategoryId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/subcategories/$subcategoryId/employees'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body)['data'] ?? [];
        return data.map((json) => Employee.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load employees');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Employee details
  static Future<Employee> getEmployeeDetails(String employeeId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/employees/$employeeId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body)['data'];
        return Employee.fromJson(data);
      } else {
        throw Exception('Failed to load employee details');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Create booking
  static Future<Booking> createBooking({
    required String employeeId,
    required String userId,
    required DateTime bookingDate,
    required String bookingTime,
    required int durationHours,
    required double amount,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/bookings'),
        headers: headers,
        body: json.encode({
          'employee_id': employeeId,
          'user_id': userId,
          'booking_date': bookingDate.toIso8601String(),
          'booking_time': bookingTime,
          'duration_hours': durationHours,
          'amount': amount,
        }),
      );

      if (response.statusCode == 201) {
        final data = json.decode(response.body)['data'];
        return Booking.fromJson(data);
      } else {
        throw Exception('Failed to create booking');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get user bookings
  static Future<List<Booking>> getUserBookings(String userId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/$userId/bookings'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body)['data'] ?? [];
        return data.map((json) => Booking.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load bookings');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get employee reviews
  static Future<List<Review>> getEmployeeReviews(String employeeId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/employees/$employeeId/reviews'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body)['data'] ?? [];
        return data.map((json) => Review.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load reviews');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Create review
  static Future<Review> createReview({
    required String bookingId,
    required String userId,
    required String employeeId,
    required double rating,
    required String comments,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/reviews'),
        headers: headers,
        body: json.encode({
          'booking_id': bookingId,
          'user_id': userId,
          'employee_id': employeeId,
          'rating': rating,
          'comments': comments,
        }),
      );

      if (response.statusCode == 201) {
        final data = json.decode(response.body)['data'];
        return Review.fromJson(data);
      } else {
        throw Exception('Failed to create review');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Search employees
  static Future<List<Employee>> searchEmployees({
    String? query,
    String? categoryId,
    String? subcategoryId,
    bool? availability,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (query != null) queryParams['query'] = query;
      if (categoryId != null) queryParams['category_id'] = categoryId;
      if (subcategoryId != null) queryParams['subcategory_id'] = subcategoryId;
      if (availability != null) queryParams['availability'] = availability.toString();

      final uri = Uri.parse('$baseUrl/employees/search').replace(queryParameters: queryParams);
      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body)['data'] ?? [];
        return data.map((json) => Employee.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search employees');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
} 