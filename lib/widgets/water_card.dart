import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WaterCard extends StatelessWidget {
  final int currentWater;
  final int targetWater;
  final Function(int) onAddWater;

  const WaterCard({
    super.key,
    required this.currentWater,
    required this.targetWater,
    required this.onAddWater,
  });

  @override
  Widget build(BuildContext context) {
    double progress = targetWater > 0
        ? (currentWater / targetWater).clamp(0.0, 1.0)
        : 0.0;

    return Column(
      children: [
        Container(
          width: 360,
          height: 100,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: .circular(16),
          ),
          child: Row(
            children: [
              // 물방울 아이콘
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(shape: .circle, color: Colors.white),
                padding: EdgeInsets.all(12),
                child: SvgPicture.asset(
                  'assets/icons/water_drop_FILL0_wght400_GRAD0_opsz24.svg',
                ),
              ),

              SizedBox(width: 16),

              // 중앙: 텍스트 & +버튼
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .center,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '$currentWater',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: .bold,
                              color: Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: ' / $targetWater ml',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade800,
                              fontWeight: .w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        SizedBox(
                          width: 72,
                          height: 23,
                          child: ElevatedButton(
                            onPressed: () => onAddWater(100),
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              backgroundColor: Colors.grey.shade800,
                              foregroundColor: Colors.white,
                            ),
                            child: Text(
                              '+ 100ml',
                              style: TextStyle(fontSize: 10),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        SizedBox(
                          width: 72,
                          height: 23,
                          child: ElevatedButton(
                            onPressed: () => onAddWater(250),
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              backgroundColor: Colors.grey.shade800,
                              foregroundColor: Colors.white,
                            ),
                            child: Text(
                              '+ 250ml',
                              style: TextStyle(fontSize: 10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // 컵 애니메이션
              Column(
                mainAxisAlignment: .center,
                children: [
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: Stack(
                      alignment: Alignment.bottomCenter, // [핵심] 아래쪽 기준으로 정렬
                      children: [
                        // 1. 파란색 물 (아래에 배치)
                        Positioned(
                          left: 4,
                          bottom: 1,
                          child: ClipRRect(
                            // 컵 바닥 곡선에 맞게 모서리 둥글게!
                            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(8)),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 700),
                              curve: Curves.easeOutBack,
                              height: 28 * progress, // 컵 내부 최대 높이 28 기준
                              width: 28,             // 컵 내부 너비
                              color: Colors.blue.shade400,
                            ),
                          ),
                        ),

                        // 2. 컵 테두리 (물 위에 덮어씌우기!)
                        SvgPicture.asset(
                          'assets/icons/cup-svgrepo-com.svg',
                          width: 40,
                          height: 40,
                        ),
                      ],
                    ),
                  ),
                  Transform.translate(
                    offset: Offset(-4, -3),
                    child: Column(
                      children: [
                        Transform.translate(
                          offset: Offset(0, 3), child: Transform.rotate(
                            angle: 3.141592 / 4,
                            child: Container(width: 6, height: 6, color: Colors.grey.shade400,)
                        ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                          decoration: BoxDecoration(color: Colors.grey.shade400, borderRadius: .circular(4)),
                          child: Text(
                            "${(progress * 100).toStringAsFixed(1)}%",
                            style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: .bold),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(width: 8),
              const Icon(Icons.more_vert, color: Colors.grey),
            ],
          ),
        ),
      ],
    );
  }
}
