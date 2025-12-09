import 'package:flutter/material.dart';

import 'core/router/go_router.dart';

class ItFinCloaca extends StatelessWidget {
  const ItFinCloaca({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'It Fin Cloaca',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: router,
    );
  }
}
