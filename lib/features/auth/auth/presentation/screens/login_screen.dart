import 'package:clean_starter_demo/core/constants/app_const.dart';
import 'package:clean_starter_demo/core/constants/app_strings.dart';
import 'package:clean_starter_demo/core/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/di/providers.dart';
import '../../../../users/presentation/screens/user_list_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  static route(BuildContext context) => context.go(AppRoutes.USERS);

  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final emailCtrl = TextEditingController(text: AppConst.TEST_USER_EMAIL);
  final passCtrl = TextEditingController(text: AppConst.TEST_USER_PASSWORD);

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authNotifierProvider);

    ref.listen(authNotifierProvider, (prev, next) {
      if (next.token != null) {
        UserListScreen.route(context);
      } else if (next.error != null) {
        context.showColoredSnackBar(next.error!);
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.title_login)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailCtrl,
              decoration: InputDecoration(labelText: AppStrings.label_email),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: passCtrl,
              decoration: InputDecoration(labelText: AppStrings.label_password),
              obscureText: true,
            ),
            const SizedBox(height: 24),
            state.loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () {
                      ref
                          .read(authNotifierProvider.notifier)
                          .login(emailCtrl.text.trim(), passCtrl.text.trim());
                    },
                    child: Text(AppStrings.label_login),
                  ),
          ],
        ),
      ),
    );
  }
}
