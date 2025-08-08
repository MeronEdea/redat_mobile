import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AuthProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String address,
    required File profilePicture,
    required File nationalId,
    required String password,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('http://127.0.0.1:8000/api/register'),
      );

      request.fields['first_name'] = firstName;
      request.fields['last_name'] = lastName;
      request.fields['email'] = email;
      request.fields['phone_number'] = phoneNumber;
      request.fields['address'] = address;
      request.fields['password'] = password;

      request.files.add(
        await http.MultipartFile.fromPath(
          'profile_picture',
          profilePicture.path,
        ),
      );

      request.files.add(
        await http.MultipartFile.fromPath('national_id', nationalId.path),
      );

      request.headers.addAll({
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      });

      var response = await request.send();
      var responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = json.decode(responseData)['message'] ?? 'Registration failed';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
