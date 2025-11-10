import 'dart:async';

import 'package:clean_starter_demo/core/constants/app_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../../auth/auth/presentation/screens/login_screen.dart';
import '../../../users/presentation/screens/user_list_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _scaleAnim = Tween<double>(begin: 0.6, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();

    Timer(const Duration(seconds: 2), () async {
      final authLocal = ref.read(authLocalSourceProvider);
      final token = await authLocal.getToken();

      if (token != null && token.isNotEmpty) {
        UserListScreen.route(context);
      } else {
        LoginScreen.route(context);
      }

    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: ScaleTransition(
          scale: _scaleAnim,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.abc, size: 90, color: Colors.white),
              const SizedBox(height: 12),
              Text(AppConst.AppTitle,
                  style: TextStyle(color: Colors.white, fontSize: 22)),
            ],
          ),
        ),
      ),
    );
  }
}
