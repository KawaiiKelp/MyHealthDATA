import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HeartRateCard extends StatelessWidget {
  final int currentHeartRate;
  final int minHeartRate;
  final int maxHeartRate;
  final VoidCallback measureHeartRate;

  const HeartRateCard({
    super.key,
    required this.currentHeartRate,
    required this.minHeartRate,
    required this.maxHeartRate,
    required this.measureHeartRate
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      height: 90,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade200,
      ),
      child: Row(
        children: [
          // 1. 왼쪽: 아이콘 영역
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              padding: const EdgeInsets.all(12.0),
              child: SvgPicture.asset(
                'assets/icons/heart-rate-svgrepo-com.svg',
              ),
            ),
          ),

          const SizedBox(width: 16),

          // 2. 중앙: 118 bpm 텍스트 + Measure 버튼
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$currentHeartRate bpm', // 상태 변수로 텍스트 갱신!
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22, // 텍스트 크기 살짝 조절
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                width: 80, // 버튼을 아담하게
                height: 26,
                child: ElevatedButton(
                  onPressed: () {
                    measureHeartRate();
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    backgroundColor: Colors.grey.shade800,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Measure',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // [핵심!] Spacer를 써서 빈 공간을 밀어내고, 그래프를 오른쪽으로 예쁘게 배치!
          const Spacer(),
          SizedBox(height: 10),
          // 3. 오른쪽: 심박수 그래프 영역 (길이 고정!)
          Container(
            width: 130, // 막대기 전체 길이를 130으로 고정해서 프로토타입처럼 아담하게!
            margin: const EdgeInsets.only(right: 20), // 오른쪽 여백
            child: LayoutBuilder(
              builder: (context, constraints) {
                double maxWidth = constraints.maxWidth;

                // [수정!] 고정된 60, 120을 버리고 상태 변수(_minHeartRate, _maxHeartRate)를 사용!
                double minBpm = minHeartRate.toDouble();
                double maxBpm = maxHeartRate.toDouble();

                // 비율 계산 (0 ~ 200 기준)
                double leftStart = (minBpm / 200) * maxWidth;
                double fillWidth = ((maxBpm - minBpm) / 200) * maxWidth;

                // 만약 측정값이 딱 1번이라 최소=최대일 경우 막대기가 안 보일 수 있으니 최소 너비(4) 보장
                if (fillWidth < 4) fillWidth = 4;

                double balloonLeft = leftStart + (fillWidth / 2) - 22;

                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 40,
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.centerLeft,
                        children: [
                          // ① 배경 회색 바
                          Container(
                            height: 10,
                            width: maxWidth,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),

                          // ② 초록색 범위 바 (AnimatedPositioned로 부드럽게 이동!)
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 500),
                            // 0.5초 동안 스르륵!
                            curve: Curves.easeInOut,
                            left: leftStart,
                            child: AnimatedContainer(
                              duration: const Duration(
                                milliseconds: 500,
                              ),
                              width: fillWidth,
                              height: 10,
                              color: Colors.lightGreen,
                            ),
                          ),

                          // ③ 하얀색 끊김 선 (이것도 애니메이션 따라가게!)
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 500),
                            left: leftStart - 1,
                            child: Container(
                              width: 2,
                              height: 10,
                              color: Colors.white,
                            ),
                          ),
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 500),
                            left: leftStart + fillWidth - 1,
                            child: Container(
                              width: 2,
                              height: 10,
                              color: Colors.white,
                            ),
                          ),

                          // ④ 60-120 범위 풍선 + 꼬리 (풍선도 부드럽게 이동!)
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                            left: balloonLeft,
                            top: -8,
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade400,
                                    borderRadius: BorderRadius.circular(
                                      4,
                                    ),
                                  ),
                                  // [수정!] 여기도 변수로 출력!D
                                  child: Text(
                                    "$minHeartRate - $maxHeartRate",
                                    style: const TextStyle(
                                      fontSize: 9,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Transform.translate(
                                  offset: const Offset(0, -3),
                                  child: Transform.rotate(
                                    angle: 3.141592 / 4,
                                    child: Container(
                                      width: 6,
                                      height: 6,
                                      color: Colors.grey.shade400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ⑤ 아래쪽 숫자 (0 -- 200)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "0",
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          "200",
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
