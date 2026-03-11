import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // 1. 공통 서버 주소 (나중에 주소 바뀌면 여기만 고치면 됨!)
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  // 2. 공통 헤더 만들기 (토큰을 알아서 챙겨주는 꿀 함수)
  static Future<Map<String, String>> _getHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('tkn');
    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${token ?? ''}"
    };
  }

  // =======================================================
  // 🟢 [Home API] 홈 화면 데이터 가져오기
  // =======================================================
  static Future<Map<String, dynamic>?> getHomeData() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/home'),
        headers: await _getHeaders(), // 위에서 만든 헤더 함수 사용!
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body); // 성공하면 데이터(Map)를 던져줌
      }
    } catch (e) {
      print("getHomeData 통신 에러: $e");
    }
    return null; // 실패하면 null 반환
  }

  // =======================================================
  // 💓 [Heart Rate API] 심박수 측정 및 가져오기
  // =======================================================
  static Future<Map<String, dynamic>?> measureHeartRate() async {
    try {
      // 1. 측정 요청 (POST)
      final postRes = await http.post(
        Uri.parse('$baseUrl/heart'),
        headers: await _getHeaders(),
      );

      if (postRes.statusCode == 200) {
        // 2. 결과 가져오기 (GET)
        final getRes = await http.get(
          Uri.parse('$baseUrl/heart'),
          headers: await _getHeaders(),
        );

        if (getRes.statusCode == 200) {
          return jsonDecode(getRes.body);
        }
      }
    } catch (e) {
      print("measureHeartRate 통신 에러: $e");
    }
    return null;
  }

  // =======================================================
  // 💧 [Water API] 물 섭취량 추가 및 가져오기
  // =======================================================
  static Future<int?> addWater(int amount) async {
    try {
      // 1. 물 추가 전송 (POST)
      final postRes = await http.post(
        Uri.parse('$baseUrl/water'),
        headers: await _getHeaders(),
        body: jsonEncode({"water": amount}),
      );

      if (postRes.statusCode == 200) {
        // 2. 갱신된 물 섭취량 가져오기 (GET)
        final getRes = await http.get(
          Uri.parse('$baseUrl/water'),
          headers: await _getHeaders(),
        );

        if (getRes.statusCode == 200) {
          final data = jsonDecode(getRes.body);
          return data['water'] as int?; // 새로 갱신된 물 섭취량만 딱 리턴!
        }
      }
    } catch (e) {
      print("addWater 통신 에러: $e");
    }
    return null; // 실패하면 null 반환
  }

  // =======================================================
  // 👤 [Profile API] 프로필 조회 및 수정
  // =======================================================
  static Future<Map<String, dynamic>?> getProfile() async {
    final response = await http.get(Uri.parse('$baseUrl/profile'), headers: await _getHeaders());
    return response.statusCode == 200 ? jsonDecode(response.body) : null;
  }

  static Future<bool> updateProfile(Map<String, dynamic> profileData) async {
    final response = await http.put(
      Uri.parse('$baseUrl/profile'),
      headers: await _getHeaders(),
      body: jsonEncode(profileData),
    );
    return response.statusCode == 200;
  }
}