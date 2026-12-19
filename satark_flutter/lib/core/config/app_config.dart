/// Central app-wide constants for Satark (PhishGuard PS5).
class AppConfig {
  const AppConfig._();

  static const String appName = 'Satark';
  static const String appSubtitle = 'PhishGuard · PS5';
  static const String tagline =
      'See the trap. Understand why. Know what to do next.';

  static const String cyberHelpline = '1930';
  static const String cybercrimePortal = 'cybercrime.gov.in';
  static const String chakshuPortal = 'sancharsaathi.gov.in';

  static const double maxContentWidth = 1080;
  static const Duration requestTimeout = Duration(seconds: 15);
}
