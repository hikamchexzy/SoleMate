import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api.config.dart';

class DashboardService {
  Future<Map<String, dynamic>> getStatistik() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/dashboard'),
      headers: {'Authorization': 'Bearer $token'},
    );

    final body = jsonDecode(response.body);
    if (response.statusCode == 200) {
      if (body is Map<String, dynamic> &&
          body['data'] is Map<String, dynamic>) {
        return body['data'] as Map<String, dynamic>;
      }
      throw const FormatException('Format respons dashboard tidak valid');
    }

    final message = body is Map<String, dynamic>
        ? body['message']?.toString()
        : null;
    final details = body is Map<String, dynamic>
        ? body['errors']?.toString()
        : null;
    final errorMessage = [
      'HTTP ${response.statusCode}',
      if (message != null && message.isNotEmpty) message,
      if (details != null && details.isNotEmpty) details,
    ].join(': ');
    throw Exception(errorMessage);
  }
}