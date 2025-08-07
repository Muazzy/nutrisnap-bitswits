import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_clean_architecture/di.dart';
import 'package:getx_clean_architecture/features/auth/presentation/controllers/auth_controller.dart';
import 'package:getx_clean_architecture/gen/assets.gen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AuthController authController;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    authController = Get.put(getIt<AuthController>());

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _animationController.forward();
    _checkAuthAndNavigate();
  }

  _checkAuthAndNavigate() async {
    Future.delayed(const Duration(milliseconds: 500), () {
      authController.checkAuthStatus();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _scaleAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Assets.images.appLogo.image(
                    width: MediaQuery.of(context).size.width * 0.5,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
