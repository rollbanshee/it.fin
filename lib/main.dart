import 'package:flutter/material.dart';
import 'package:it_fin_cloaca/app.dart';
import 'package:it_fin_cloaca/core/data/local/prefs_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsService.init();
  runApp(const ItFinCloaca());
}
