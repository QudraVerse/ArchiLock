import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:archilock/src/utils/credentials.dart';
import 'package:archilock/src/utils/helpers.dart';
import 'dart:io';

class ApiService {
  //static const String baseUrl = 'https://archiLock.com/api'; // Your Laravel API URL
  //static const String baseUrlstorage = 'https://archiLock.com/storage/app/public';

    static const String baseUrl = 'http://127.0.0.1:8000/api'; // Your Laravel API URL
    static const String baseUrlstorage = 'http://127.0.0.1:8000/storage';


    Future<http.Response> updatePhoneNumber(
        String countryCode, String phoneNumber) async {
        try {
            // Retrieve the saved token from shared preferences
            String? token = await getSharedPref('auth_token');
            if (token == null) {
                print('No token found. User is not authenticated.');
                throw Exception('Authentication token is missing.');
            }

            final response = await http.post(
                Uri.parse('$baseUrl/ARCHILOCK/registernumber'),
                headers: {
                    'Content-Type': 'application/json',
                    'Authorization': 'Bearer $token',
                    // Send the token as part of the Authorization header
                },
                body: jsonEncode({
                    'country_code': countryCode,
                    'phone_number': phoneNumber,
                }),
            );

            if (response.statusCode == 200) {
                print('Phone number updated successfully.');
            } else {
                print(
                    'Failed to update phone number: ${response.statusCode} - ${response.body}');
            }

            return response; // Return the response from the API
        } catch (e) {
            print('Error during phone number update: $e');
            rethrow; // Rethrow the error for further handling if needed
        }
    }

    // forgetpassword
    Future<http.Response> forgetpassword(String email) async {
        try {
            final response = await http.post(
                Uri.parse('$baseUrl/ARCHILOCK/forgetpassword'),
                headers: {'Content-Type': 'application/json'},
                body: jsonEncode({'email': email}),
            );

            print("status code: ${response.statusCode}");
            print("response body: ${response.body}");

            return response;
        } catch (e) {
            print('Error during password reset: $e');
            throw Exception('Failed to reset password.');
        }
    }

    Future<bool> validateCode(String emailOrPhone, String code) async {
        final response = await http.post(
            Uri.parse('$baseUrl/ARCHILOCK/validatecode'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'email_or_phone': emailOrPhone, 'code': code}),
        );

        print("ValidateCode status: ${response.statusCode}");
        print("ValidateCode body: ${response.body}");

        return response.statusCode == 201;
    }


    Future<http.Response> sendCode(String emailOrPhone) async {
        try {
            final response = await http.post(
                Uri.parse('$baseUrl/ARCHILOCK/validationemail'), // <-- Your API to send the code
                headers: {'Content-Type': 'application/json'},
                body: jsonEncode({'email_or_phone': emailOrPhone}),
            );

            print("SendCode status: ${response.statusCode}");
            print("SendCode body: ${response.body}");
            return response;
        } catch (e) {
            print('Error sending code: $e');
            throw Exception('Failed to send code.');
        }
    }

    // Registration
    Future<http.Response> registerUser(
        String name, String email, String password) async {
        try {
            final response = await http.post(
                Uri.parse('$baseUrl/ARCHILOCK/register'),
                headers: {'Content-Type': 'application/json'},
                body: jsonEncode({'name': name, 'email': email, 'password': password}),
            );

            print("status code: ${response.statusCode}");
            print("status body: ${response.body}");

            if (response.statusCode == 201) {
                // Use 201 since it's the status for resource creation
                var responseData = jsonDecode(response.body);
                String token = responseData['token'];
                int userId = responseData['userId']; // Store userId as an integer

                // Save token and userId for later use
                sharedPrefSave('userId', userId.toString()); // Save userId as int
                sharedPrefSave('auth_token', token);

                print('Token saved: $token');
                print('User ID saved: $userId');
            }

            return response;
        } catch (e) {
            print('Error creating user profile: $e');
            throw Exception('Failed to create user profile.');
        }
    }

    // loginUser
    Future<http.Response> loginUser(String email, String password) async {
        try {
            final response = await http.post(
                Uri.parse('$baseUrl/ARCHILOCK/login'),
                headers: {'Content-Type': 'application/json'},
                body: jsonEncode({'email': email, 'password': password}),
            );

            print("status code: ${response.statusCode}");
            print("status body: ${response.body}");

            if (response.statusCode == 201) {
                // Use 201 since it's the status for resource creation
                var responseData = jsonDecode(response.body);
                String token = responseData['token'];
                int userId = responseData['userId']; // Store userId as an integer
                Credential.id = userId;

                // Save token and userId for later use
                sharedPrefSave('userId', userId.toString()); // Save userId as int
                sharedPrefSave('auth_token', token);

                print('Token saved: $token');
                print('User ID saved: $userId');
            } else {
                print('Invalid credentials or login failed');
            }

            return response;
        } catch (e) {
            print('Error logging in user: $e');
            throw Exception('Failed to log in user.');
        }
    }
}