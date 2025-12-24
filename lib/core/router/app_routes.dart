class AppRoutes {
  AppRoutes._();
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String auth = '/auth';
  static const String webView = '/webview';
  static const String pdfViewer = '/pdf_viewer';
  static const String home = '/home';
  static const String loanTerms = '$home/loan_terms';
  static const String settings = '$home/settings';
  static const String myData = '$home/my_data';
  static const String addCard = '$home/add_card';
  static const String paymentSchedule = '$home/payment_schedule';
  static const String aboutUs = '$home/about_us';
  static const String documents = '$home/documents';

  static String getHomeRoutesPath(String route) =>
      route.replaceFirst('${AppRoutes.home}/', '');
}
