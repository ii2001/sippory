import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sippory/core/constants/app_constants.dart';
import 'package:sippory/core/router/app_router.dart';
import 'package:sippory/core/theme/app_theme.dart';

class SipporyApp extends ConsumerWidget {
  const SipporyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: AppConstants.appName,
      theme: AppTheme.light,
      routerConfig: ref.watch(goRouterProvider),
      debugShowCheckedModeBanner: false,
    );
  }
}
