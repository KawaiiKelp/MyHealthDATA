import 'dart:async'; // Timer를 쓰기 위해 꼭 필요해!
import 'dart:convert';
import 'dart:ffi';
import 'dart:math'; // 랜덤 숫자를 뽑기 위해 필요해!
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:my_health_data/widgets/bmi_card.dart';
import 'package:my_health_data/widgets/foods_card.dart';
import 'package:my_health_data/widgets/heart_rate_card.dart';
import 'package:my_health_data/widgets/steps_card.dart';
import 'package:my_health_data/widgets/water_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _weight = 0.0;
  double _height = 0.0;
  double _bmi = 0.0;

  Timer? _stepTimer; // 3초마다 돌아갈 타이머

  String _userName = "User";

  // 걸음 수 상태를 저장할 변수
  int _currentSteps = 2578; // 현재 걸음 수
  int _targetSteps = 5000; // 목표 걸음 수

  // 심박수 변수들
  int _currentHeartRate = 118; // 마지막 측정 bpm
  int _minHeartRate = 60; // 오늘 최소 bpm
  int _maxHeartRate = 120; // 오늘 최대 bpm

  // 물 변수
  int _currentWater = 250;
  int _targetWater = 2000;

  // [새로 추가] 음식 리스트 데이터 (최소 5개 이상)
  List<Map<String, String>> _foodList = [
    {"image": "assets/images/breakfast-5204360_640.jpg", "type": "Breakfast"},
    {"image": "assets/images/burger-987256_640.jpg", "type": "Lunch"},
    {"image": "assets/images/chocolate-8455786_640.jpg", "type": "Snack"},
    {"image": "assets/images/club-sandwich-3538455_640.jpg", "type": "Lunch"},
    {"image": "assets/images/pizza-3007395_640.jpg", "type": "Dinner"},
    {"image": "assets/images/ramen-7238665_640.jpg", "type": "Dinner"},
  ];

  // 음식 삭제 함수
  void _deleteFood(int index) {
    setState(() {
      _foodList.removeAt(index);
    });
  }

  @override
  void initState() {
    super.initState();
    _loadHomeData();
    _startStepTimer();
  }

  // 3초마다 실행되는 함수
  void _startStepTimer() {
    // Timer.periodic = 정해진 시간마다 안의 코드를 무한 반복하는 함수
    _stepTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      // 0 ~ 10 사이의 랜덤 숫자 뽑기
      int randomSteps = Random().nextInt(11);

      // 화면 갱신
      setState(() {
        _currentSteps += randomSteps; // 기존 걸음 수에 더하기
      });

      print('3초 경과! 추가된 걸음: $randomSteps, 총 걸음: $_currentSteps');

      // TODO: API 전송 코드
    });
  }

  Future<void> _loadHomeData() async {
    // ApiService한테 "홈 데이터 가져와!" 라고 시키기만 하면 됨
    final data = await ApiService.getHomeData();

    if (data != null) {
      setState(() {
        _userName = data['mberNm'] ?? "User";
        _height = (data['height'] ?? 0).toDouble();
        _weight = (data['weight'] ?? 0).toDouble();
        _currentSteps = data['stepCount'] ?? 0;
        _targetSteps = data['stepTarget'] ?? 5000;

        if (_height > 0) {
          double heightInMeters = _height / 100;
          _bmi = _weight / (heightInMeters * heightInMeters);
        }
      });
    }
  }

  Future<void> _measureHeartRate() async {
    // ApiService한테 "심박수 측정해서 데이터 줘!" 라고 시킴
    final data = await ApiService.measureHeartRate();

    if (data != null) {
      setState(() {
        _currentHeartRate = data['lastHeartRate'] ?? 118;
        _minHeartRate = data['minRange'] ?? 60;
        _maxHeartRate = data['maxRange'] ?? 120;
      });
    }
  }

  // 2. 클래스 내부에 함수 만들기 (api_service 호출!)
  Future<void> _handleAddWater(int amount) async {
    final newWater = await ApiService.addWater(amount);

    if (newWater != null) {
      setState(() {
        _currentWater = newWater; // 화면 갱신! 애니메이션 촤아아악!
      });
    }
  }

  // 타이머 종료 (안 하면 백그라운드에서 돌아가서 폰 터짐)
  @override
  void dispose() {
    _stepTimer?.cancel(); // 화면 나갈때 타이머 끄기
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // BMI


    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: 12),
                Text(
                  'Hello $_userName,',
                  style: TextStyle(fontSize: 24, letterSpacing: -0.2),
                ),
              ],
            ),
            SizedBox(height: 12),
            // BMI
            BmiCard(height: _height, weight: _weight, bmi: _bmi),
            SizedBox(height: 12),
            Row(
              children: [
                SizedBox(width: 12),
                Text(
                  'Steps',
                  style: TextStyle(fontSize: 24, letterSpacing: -0.2),
                ),
              ],
            ),
            SizedBox(height: 12),
            // 걸음
            StepsCard(currentSteps: _currentSteps, targetSteps: _targetSteps),
            SizedBox(height: 12),
            Row(
              children: [
                SizedBox(width: 12),
                Text(
                  'Heart Rate',
                  style: TextStyle(fontSize: 24, letterSpacing: -0.2),
                ),
              ],
            ),
            SizedBox(height: 12),
            // 하트 레이트
            HeartRateCard(currentHeartRate: _currentHeartRate, minHeartRate: _minHeartRate, maxHeartRate: _maxHeartRate, measureHeartRate: _measureHeartRate),
            const SizedBox(height: 24),
            Row(
              children: const [
                SizedBox(width: 12),
                Text(
                  'Foods',
                  style: TextStyle(fontSize: 24, letterSpacing: -0.2),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // 음식
            FoodsCard(foodList: _foodList, deleteFood: _deleteFood),
            const SizedBox(height: 24),
            Row(
              children: const [
                SizedBox(width: 12),
                Text(
                  'Water',
                  style: TextStyle(fontSize: 24, letterSpacing: -0.2),
                ),
              ],
            ),
            const SizedBox(height: 12,),
            WaterCard(currentWater: _currentWater, targetWater: _targetWater, onAddWater: _handleAddWater),
            SizedBox(height: 24,)
          ],
        ),
      ),
    );
  }
}
