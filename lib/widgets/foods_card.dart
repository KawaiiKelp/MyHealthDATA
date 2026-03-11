import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FoodsCard extends StatelessWidget {
  // [새로 추가] 음식 리스트 데이터 (최소 5개 이상)
  final List<Map<String, String>> foodList;

  // 음식 삭제 함수
  final Function(int) deleteFood;

  const FoodsCard({
    super.key,
    required this.foodList,
    required this.deleteFood,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      height: 80,
      // 사진 들어갈 높이
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: .circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(shape: .circle, color: Colors.white),
            padding: EdgeInsets.all(12),
            child: SvgPicture.asset('assets/icons/food-dinner-svgrepo-com.svg'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 100,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // 남은 가로 공간을 3으로 나눠서 사진 하나의 너비를 결정
                  double itemWidth = constraints.maxWidth / 3;

                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: foodList.length,
                    itemBuilder: (context, index) {
                      final food = foodList[index];
                      return Container(
                        width: itemWidth,
                        // [핵심 1] X 버튼이 사진 밖으로 튀어나갈 '여유 공간(Padding)'을 위랑 오른쪽에 만들어 줌!
                        padding: const EdgeInsets.only(
                          top: 8,
                          right: 8,
                          left: 4,
                          bottom: 4,
                        ),
                        alignment: .center,
                        child: AspectRatio(
                          aspectRatio: 1.0,
                          child: Stack(
                            clipBehavior: Clip.none,
                            // [핵심 2] 영역 밖으로 튀어나가는 걸 허락한다!
                            children: [
                              // ① 음식 사진
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                // 도면 보니까 둥글기가 아주 살짝이네!
                                child: Image.asset(
                                  food["image"]!,
                                  width: double.infinity,
                                  height: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              // ② 종류 텍스트 (아래쪽)
                              Positioned(
                                bottom: 4,
                                left: 0,
                                right: 0,
                                child: Text(
                                  food["type"]!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 11,
                                  ),
                                ),
                              ),

                              // ③ 삭제(X) 버튼 (우측 상단 모서리에 튀어나오게!)
                              Positioned(
                                top: -6, // [핵심 3] 위로 6픽셀 튀어나가라!
                                right: -6, // [핵심 3] 오른쪽으로 6픽셀 튀어나가라!
                                child: InkWell(
                                  onTap: () => deleteFood(index),
                                  child: Container(
                                    width: 18,
                                    // 동그라미 크기
                                    height: 18,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white,
                                      // [핵심 4] 얇은 회색 테두리 추가!
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                        width: 1,
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'X', // Icon 대신 텍스트 사용!
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey,
                                        height: 1.1, // 텍스트가 정중앙에 오도록 미세조정
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
