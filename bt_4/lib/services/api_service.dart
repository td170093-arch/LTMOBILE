
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/fact_model.dart';

class ApiService {
  // GET lấy thông tin về mèo
  Future<String?> getRandomFact() async {
    final url = Uri.parse('https://catfact.ninja/fact');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final fact = FactModel.fromJson(data);
        return fact.fact;
      } else {
        throw Exception('Không tải được dữ liệu');
      }
    } catch (e) {
      throw Exception('Lỗi kết nối: $e');
    }
  }

  // POST đăng ký
  Future<Map<String, dynamic>> registerAPI(
      String email,
      String password,
      ) async {
    final url = Uri.parse('https://reqres.in/api/register');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': 'Đăng ký thành công',
          'token': data['token'],
        };
      }

      return {
        'success': false,
        'message': data['error'] ?? 'Đăng ký thất bại',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Lỗi kết nối: $e',
      };
    }
  }

  // POST đăng nhập
  Future<Map<String, dynamic>> loginAPI(
      String email,
      String password,
      ) async {
    final url = Uri.parse('https://reqres.in/api/login');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': 'Đăng nhập thành công',
          'token': data['token'],
        };
      }

      return {
        'success': false,
        'message': data['error'] ?? 'Đăng nhập thất bại',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Lỗi kết nối: $e',
      };
    }
  }
}
