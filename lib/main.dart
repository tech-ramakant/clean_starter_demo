import 'package:clean_starter_demo/core/constants/app_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/navigation/app_router.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: AppConst.AppTitle,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
    );

  }
}
