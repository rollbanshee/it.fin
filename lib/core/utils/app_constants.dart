import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:it_fin_cloaca/core/router/app_routes.dart';
import 'package:it_fin_cloaca/core/theme/app_assets.dart';
import 'package:url_launcher/url_launcher.dart';

class AppConstants {
  static Future<void> openEmail(String email) async {
    final uri = Uri(scheme: 'mailto', path: email);

    if (!await launchUrl(uri)) {
      throw 'Не удалось открыть почту';
    }
  }

  static Future<void> callPhone(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);

    if (!await launchUrl(uri)) {
      throw 'Не удалось совершить звонок';
    }
  }

  static void urlNavigate(BuildContext context, String url) {
    if (url.contains('.pdf')) {
      context.push(AppRoutes.pdfViewer, extra: url);
    } else {
      context.push(AppRoutes.webView, extra: url);
    }
  }

  static String formattedDate(DateTime? date) {
    if (date == null) return '';
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString().padLeft(2, '0');

    return '$day.$month.$year';
  }

  static String calcDeadlineFormat(DateTime? date) {
    if (date == null) return '';
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = (date.year % 100).toString().padLeft(2, '0');

    return '$day.$month.$year';
  }

  static DateTime addDaysFromToday(int days) {
    final now = DateTime.now();
    return now.add(Duration(days: days));
  }

  static String getCardIcon(String cardNumber) {
    switch (cardNumber.substring(0, 4)) {
      case '1234':
        return AppAssets.mirGreen;
      case '4321':
        return AppAssets.mirRed;
      default:
        return AppAssets.mirGreen;
    }
  }

  static String getCardcShortNumber(String cardNumber) {
    return '···· ${cardNumber.substring(cardNumber.length - 4)}';
  }

  static String generateOrderNumber() {
    final random = Random();
    final letter = String.fromCharCode(65 + random.nextInt(26));
    final firstPart = random.nextInt(900) + 100;
    final secondPart = random.nextInt(900000) + 100000;
    return '$letter$firstPart-$secondPart';
  }
}
