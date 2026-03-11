import 'package:flutter/material.dart';
import 'package:my_health_data/screens/sign_in_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _symbolOpacity = 0.0;
  double _textOpacity = 0.0;

  @override
  void initState() {
    super.initState();
    _startAnimations();
  }

  Future<void> _startAnimations() async {
    // 흰 화면 표시 후 아주 잠깐 대기
    await Future.delayed(const Duration(milliseconds: 300));

    if (mounted) {
      setState(() {
        _symbolOpacity = 1.0;
      });
    }

    // 요소는 각각 '다른 시간'에 애니메이션 되어야 하므로 0.8초 대기
    await Future.delayed(const Duration(milliseconds: 800));

    if (mounted) {
      setState(() {
        _textOpacity = 1.0;
      });
    }

    // 모든 애니메이션 종료 후 2초 대기
    await Future.delayed(const Duration(milliseconds: 2000));

    // 2초 이내에 SIGN-IN 페이지로 이동
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SignInScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 심볼 애니메이션
            AnimatedOpacity(
              opacity: _symbolOpacity,
              duration: const Duration(seconds: 1),
              child: Image.asset(
                'assets/images/symbol.png',
                width: 120,
                height: 120,
              ),
            ),
            const SizedBox(height: 24),
            // 텍스트 애니메이션
            AnimatedOpacity(
              opacity: _textOpacity,
              duration: const Duration(seconds: 1),
              child: const Text(
                'MY Health DATA',
                style: TextStyle(
                  fontFamily: 'NotoSansKR',
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
