import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'routes/app_router.dart';
import 'theme/light_theme.dart';

class MSAPAlumniApp extends ConsumerWidget {
  const MSAPAlumniApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'MSAP Alumni Association',
      theme: buildLightTheme(),
      routerConfig: router,
    );
  }
}
