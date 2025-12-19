import 'package:it_fin_cloaca/core/theme/app_assets.dart';

class AppConstants {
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
}
