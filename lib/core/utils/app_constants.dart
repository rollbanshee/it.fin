class AppConstants {
  static String addDaysFromTodayFormatted(int days) {
    final date = _addDaysFromToday(days);

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = (date.year % 100).toString().padLeft(2, '0');

    return '$day.$month.$year';
  }

  static DateTime _addDaysFromToday(int days) {
    if (days < 0 || days > 100) {
      throw ArgumentError('days must be between 0 and 100');
    }

    final now = DateTime.now();
    return now.add(Duration(days: days));
  }
}
