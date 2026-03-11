import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BmiCard extends StatelessWidget {
  // 1. 외부(HomeScreen)에서 받아올 데이터 선언
  final double height;
  final double weight;
  final double bmi;

  // 2. 생성자 필수 세팅 (required)
  const BmiCard({
    super.key,
    required this.height,
    required this.weight,
    required this.bmi,
  });

  // [꿀팁] 코드가 너무 길어지면 이렇게 함수로 빼는 게 속도도 빠르고 가독성도 좋아!
  Widget _buildBmiInfo(String value, String unit) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Text(unit, style: const TextStyle(fontSize: 16)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // 1. 요구사항: 최소 10 ~ 최대 60 사이로 묶어두기 (clamp 함수 사용!)
    double clampedBmi = bmi.clamp(10.0, 60.0);
    // 2. 퍼센트 계산 (0.0 ~ 1.0 사이의 값)
    double bmiPercent = (clampedBmi - 10) / 50;

    return Container(
      width: 360,
      height: 120, // 높이는 다시 살짝 줄여도 돼!
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      // [핵심 1] 전체를 Row로 먼저 나눈다!
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 1. 왼쪽: 아이콘 구역
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 8.0),
            child: SvgPicture.asset(
              'assets/icons/man_FILL0_wght400_GRAD0_opsz24.svg',
              width: 80,
            ),
          ),

          // 2. 오른쪽: [숫자들 + 그라데이션 바] 구역 (Expanded로 남은 공간 다 차지!)
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // 위아래 중앙
              children: [
                // ① 윗줄: 숫자 정보들
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildBmiInfo(height.toStringAsFixed(1), "Cm"),
                    Container(
                      height: 24,
                      width: 1,
                      color: Colors.grey.shade400,
                      margin: const EdgeInsets.only(bottom: 4),
                    ),
                    _buildBmiInfo(weight.toStringAsFixed(1), "Kg"),
                    Container(
                      height: 24,
                      width: 1,
                      color: Colors.grey.shade400,
                      margin: const EdgeInsets.only(bottom: 4),
                    ),
                    _buildBmiInfo(bmi.toStringAsFixed(2), "bmi"),
                  ],
                ),

                const SizedBox(height: 12), // 숫자와 바 사이 간격
                // ② 아랫줄: 그라데이션 바 (오른쪽 패딩 살짝 줘서 덜 답답하게!)
                Padding(
                  padding: const EdgeInsets.only(right: 16.0, left: 8.0),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // 이제 constraints.maxWidth는 아이콘을 제외한 '오른쪽 구역'의 너비야!
                      double barWidth = constraints.maxWidth;
                      double leftPosition = (bmiPercent * barWidth) - 20;

                      return SizedBox(
                        height: 36,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // 막대기
                            Container(
                              height: 12,
                              width: barWidth,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                gradient: const LinearGradient(
                                  colors: [
                                    Colors.blue,
                                    Colors.green,
                                    Colors.yellow,
                                    Colors.orange,
                                    Colors.red,
                                  ],
                                ),
                              ),
                            ),
                            // 흰색 포지션 선
                            Positioned(
                              top: -2,
                              left: bmiPercent * barWidth,
                              child: Container(
                                width: 2,
                                height: 16,
                                color: Colors.white,
                              ),
                            ),
                            // BMI 풍선
                            Positioned(
                              top: 16,
                              left: leftPosition,
                              child: Container(
                                width: 40,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade400,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 2,
                                ),
                                child: Text(
                                  bmi.toStringAsFixed(2),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
