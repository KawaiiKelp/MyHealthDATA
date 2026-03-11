import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'home_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const Scaffold(body: Center(child: Text("Alarm"))),
    const Scaffold(body: Center(child: Text("Workout"))),
    const Scaffold(body: Center(child: Text("My Page"))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MY Health DATA'), // 현재 탭에 맞는 제목 표시
        backgroundColor: Colors.grey.shade900,
        foregroundColor: Colors.white,
        titleTextStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        actions: [
          // 현재 페이지가 Home일 때만 로그아웃 버튼 보여주기 (예시)
          if (_currentIndex == 0)
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () {
                // TODO: 로그아웃 로직
              },
            ),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),

        // [디테일] 폰트 크기, 배경색 등 프로토타입과 맞추기
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.grey.shade900,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,

        items: [
          // [수정] SvgPicture.asset을 사용해서 SVG 아이콘 로드!
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/home-1-svgrepo-com.svg', width: 24, height: 24, colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn)),
            activeIcon: SvgPicture.asset('assets/icons/home-1-svgrepo-com.svg', width: 24, height: 24, colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn)),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/alarm-clock-svgrepo-com.svg', width: 24, height: 24, colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn)),
            activeIcon: SvgPicture.asset('assets/icons/alarm-clock-svgrepo-com.svg', width: 24, height: 24, colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn)),
            label: 'Alarm',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/run-on-treadmill-exercise-work-out-run-svgrepo-com.svg', width: 24, height: 24, colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn)),
            activeIcon: SvgPicture.asset('assets/icons/run-on-treadmill-exercise-work-out-run-svgrepo-com.svg', width: 24, height: 24, colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn)),
            label: 'Workout',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/user-svgrepo-com.svg', width: 24, height: 24, colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn)),
            activeIcon: SvgPicture.asset('assets/icons/user-svgrepo-com.svg', width: 24, height: 24, colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn)),
            label: 'My Page',
          ),
        ],
      ),
    );
  }
}
