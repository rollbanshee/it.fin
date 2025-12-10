import 'package:flutter/material.dart';
import 'package:it_fin_cloaca/app.dart';
import 'package:it_fin_cloaca/core/data/local/prefs_service.dart';

import 'core/di/get_it.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsService.init();
  await initDI();
  runApp(const ItFinCloaca());
}
