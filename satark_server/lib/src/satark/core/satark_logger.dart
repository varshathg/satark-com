import 'package:serverpod/serverpod.dart';

import 'privacy_utils.dart';

/// Structured logger wrapper that sanitizes messages before emitting them.
class SatarkLogger {
  const SatarkLogger._();

  static void info(Session session, String component, String message) {
    session.log(
      '[satark:$component] ${PrivacyUtils.sanitizedPreview(message, maxLength: 320)}',
      level: LogLevel.info,
    );
  }

  static void warning(Session session, String component, String message) {
    session.log(
      '[satark:$component] ${PrivacyUtils.sanitizedPreview(message, maxLength: 320)}',
      level: LogLevel.warning,
    );
  }

  static void error(
    Session session,
    String component,
    String message, {
    Object? exception,
    StackTrace? stackTrace,
  }) {
    session.log(
      '[satark:$component] ${PrivacyUtils.sanitizedPreview(message, maxLength: 320)}',
      level: LogLevel.error,
      exception: exception,
      stackTrace: stackTrace,
    );
  }
}
