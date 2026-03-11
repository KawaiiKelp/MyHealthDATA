import 'package:flutter/material.dart';

class StepsCard extends StatelessWidget {
  final int currentSteps;
  final int targetSteps;

  const StepsCard({
    super.key,
    required this.currentSteps,
    required this.targetSteps
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // 1. 왼쪽: 숫자 + 텍스트 영역 (고정 너비)
          SizedBox(
            width: 100, // 너비를 충분히 줘서 글자가 잘리지 않게!
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$currentSteps",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "/ $targetSteps Steps",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(width: 32), // 간격
          // 2. 오른쪽: 그래프 영역 (남은 공간 다 차지)
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                double maxWidth = constraints.maxWidth;
                double progress = (currentSteps / targetSteps).clamp(
                  0.0,
                  1.0,
                );
                double fillWidth = maxWidth * progress;

                return Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.centerLeft, // 막대기들이 위아래 중앙에 오도록!
                  children: [
                    // 1. 배경 회색 바
                    Container(
                      height: 12,
                      width: maxWidth,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),

                    // 2. 초록색 진행 바 (ClipRRect로 모서리 탈출 방지!)
                    ClipRRect(
                      borderRadius: .horizontal(
                        left: Radius.circular(12),
                        right: Radius.zero,
                      ),
                      child: Container(
                        height: 12,
                        width: fillWidth,
                        color: Colors.lightGreen,
                      ),
                    ),

                    // 3.[새로 추가!] 하얀색 끊김 선 (디테일 쩔어!)
                    Positioned(
                      left: fillWidth - 2, // 초록 바 끝부분에 살짝 걸치게!
                      child: Container(
                        height: 12, // 바 높이랑 똑같이
                        width: 2, // 선의 두께
                        color: Colors.white, // 배경색과 같거나 완전 하얀색으로!
                      ),
                    ),

                    // 4. 완벽 밀착 풍선!
                    Positioned(
                      left: fillWidth - 18, // 퍼센트에 맞춰서 위치 조절
                      top: -24, // 위로 띄우기
                      child: Column(
                        children: [
                          // 풍선 몸통
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade400,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              "${(progress * 100).toInt()}%",
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          // 풍선 꼬리 (마름모 모양을 만들어서 위로 살짝 당김!)
                          Transform.translate(
                            offset: const Offset(0, -3),
                            // [핵심] 몸통 쪽으로 -3픽셀 끌어올려서 딱 붙임!
                            child: Transform.rotate(
                              angle: 3.141592 / 4, // 45도 회전! (다이아몬드 모양)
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
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
