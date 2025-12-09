import 'package:flutter/material.dart';

import 'core/router/go_router.dart';
import 'core/theme/app_assets.dart';

class ItFinCloaca extends StatelessWidget {
  const ItFinCloaca({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'It Fin Cloaca',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: AppAssets.fontInter,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: router,
    );
  }
}
