import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:my_health_data/screens/sign_in_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service.dart';
import 'main_layout.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // 프로필 저장용 변수
  String mberNm = '';
  String sexdstn = '';
  double height = 0.0;
  double weight = 0.0;
  String brthdy = '';
  int stepTarget = 0;
  int waterTarget = 0;

  String _selectedGender = 'M';

  String _username = '';

  // Profile
  TextEditingController _usernameController = TextEditingController();
  TextEditingController _heightController = TextEditingController();
  TextEditingController _weightController = TextEditingController();
  TextEditingController _brthdyController = TextEditingController();

  // Target
  TextEditingController _stepController = TextEditingController();
  TextEditingController _waterController = TextEditingController();

  // 1. initState에서 fetchProfile 대신 서비스 사용
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await ApiService.getProfile();
    if (data != null && mounted) {
      setState(() {
        _usernameController.text = data['mberNm'] ?? '';
        _heightController.text = data['height']?.toString() ?? '';
        _weightController.text = data['weight']?.toString() ?? '';
        _brthdyController.text = data['brthdy'] ?? '';
        _stepController.text = data['stepTarget']?.toString() ?? '';
        _waterController.text = data['waterTarget']?.toString() ?? '';
        _selectedGender = data['sexdstn'] ?? 'M';
        mberNm = data['mberNm'] ?? 'User'; // 인사말용 변수 업데이트
      });
    }
  }

// 2. Complete 버튼 로직 (MainLayout 이동 포함!)
  Future<void> _saveProfile() async {
    final success = await ApiService.updateProfile({
      "mberNm": _usernameController.text,
      "sexdstn": _selectedGender,
      "height": double.tryParse(_heightController.text) ?? 0.0,
      "weight": double.tryParse(_weightController.text) ?? 0.0,
      "brthdy": _brthdyController.text,
      "stepTarget": int.tryParse(_stepController.text) ?? 0,
      "waterTarget": int.tryParse(_waterController.text) ?? 0,
    });

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('저장 완료!')));

      // [중요!] 여기서 MainLayout으로 이동
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const MainLayout()),
            (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile & Target'),
        centerTitle: true,
        backgroundColor: Colors.grey.shade900,
        foregroundColor: Colors.white,
        titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: 20),
                Text(
                  'Hi ${mberNm}',
                  style: TextStyle(fontSize: 24, letterSpacing: -0.8),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                SizedBox(width: 20),
                Text(
                  'Profile,',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(140, 160),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: Colors.grey.shade200,
                    side: _selectedGender == 'M'
                        ? BorderSide(color: Colors.black, width: 2.0)
                        : BorderSide.none,
                  ),
                  onPressed: () {
                    setState(() {
                      _selectedGender = 'M';
                    });
                  },
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/man_FILL0_wght400_GRAD0_opsz24.svg',
                        // pubspec.yaml에 등록한 경로
                        width: 100,
                        height: 100,
                        colorFilter: ColorFilter.mode(
                          _selectedGender == 'M'
                              ? Colors.black
                              : Colors.grey.shade600,
                          BlendMode.srcIn,
                        ),
                      ),
                      Text('Male', style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
                SizedBox(width: 40),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(140, 160),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: Colors.grey.shade200,
                    side: _selectedGender == 'W'
                        ? BorderSide(color: Colors.black, width: 2.0)
                        : BorderSide.none,
                  ),
                  onPressed: () {
                    setState(() {
                      _selectedGender = 'W';
                    });
                  },
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/woman_FILL0_wght400_GRAD0_opsz24.svg',
                        // pubspec.yaml에 등록한 경로
                        width: 100,
                        height: 100,
                        colorFilter: ColorFilter.mode(
                          _selectedGender == 'W'
                              ? Colors.black
                              : Colors.grey.shade600,
                          BlendMode.srcIn,
                        ),
                      ),
                      Text('Female', style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  TextField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person, color: Colors.grey),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      hintText: 'Competitor 99',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.2,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _heightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(10), // 아이콘 주변 여백
                        child: SvgPicture.asset(
                          'assets/icons/height-svgrepo-com.svg',
                          // 2. 거대화 방지! 크기를 딱 고정해줌
                          width: 24,
                          height: 24,
                          colorFilter: const ColorFilter.mode(
                            Colors.grey,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      hintText: '182.5',
                      hintStyle: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.2,
                      ),
                      suffixIcon: const Padding(
                        padding: EdgeInsets.only(right: 16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Cm',
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _weightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12), // 아이콘 주변 여백
                        child: SvgPicture.asset(
                          'assets/icons/weight-svgrepo-com.svg',
                          // 2. 거대화 방지! 크기를 딱 고정해줌
                          width: 16,
                          height: 16,
                          colorFilter: const ColorFilter.mode(
                            Colors.grey,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      hintText: '80.5',
                      hintStyle: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.2,
                      ),
                      suffixIcon: const Padding(
                        padding: EdgeInsets.only(right: 16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Kg',
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _brthdyController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(10), // 아이콘 주변 여백
                        child: SvgPicture.asset(
                          'assets/icons/cake-svgrepo-com.svg',
                          // 2. 거대화 방지! 크기를 딱 고정해줌
                          width: 24,
                          height: 24,
                          colorFilter: const ColorFilter.mode(
                            Colors.grey,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      hintText: '1986. 09. 30',
                      hintStyle: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.2,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                SizedBox(width: 20),
                Text(
                  'Target,',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 8,
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _stepController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(10), // 아이콘 주변 여백
                        child: SvgPicture.asset(
                          'assets/icons/footprint_FILL0_wght400_GRAD0_opsz24.svg',
                          // 2. 거대화 방지! 크기를 딱 고정해줌
                          width: 24,
                          height: 24,
                          colorFilter: const ColorFilter.mode(
                            Colors.grey,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      hintText: '5,000',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.2,
                      ),
                      suffixIcon: const Padding(
                        padding: EdgeInsets.only(right: 16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Steps',
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _waterController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(10), // 아이콘 주변 여백
                        child: SvgPicture.asset(
                          'assets/icons/water_drop_FILL0_wght400_GRAD0_opsz24.svg',
                          // 2. 거대화 방지! 크기를 딱 고정해줌
                          width: 24,
                          height: 24,
                          colorFilter: const ColorFilter.mode(
                            Colors.grey,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      hintText: '2,000',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.2,
                      ),
                      suffixIcon: const Padding(
                        padding: EdgeInsets.only(right: 16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'ml',
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                  SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          _saveProfile();
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade900,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)
                            )
                        ),
                        child: Text('Complete'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
