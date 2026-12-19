import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Privacy-first hashing and PII masking utilities.
/// Ensures raw phone numbers, emails, or account numbers never leak into
/// community threat feeds or server logs.
class PrivacyUtils {
  const PrivacyUtils._();

  static final RegExp _phonePattern = RegExp(
    r'(?:\+?\d[\d\s\-]{7,13}\d)',
  );
  static final RegExp _emailPattern = RegExp(
    r'([A-Za-z0-9._%+\-]{1,64})@([A-Za-z0-9.\-]+\.[A-Za-z]{2,})',
  );
  static final RegExp _longDigitsPattern = RegExp(r'\b\d{10,18}\b');
  static final RegExp _whitespacePattern = RegExp(r'\s+');

  /// Computes a normalized SHA-256 hex digest for deduplication/fingerprinting.
  static String sha256Hex(String input) {
    final normalized = input.trim().toLowerCase().replaceAll(
      _whitespacePattern,
      ' ',
    );
    return sha256.convert(utf8.encode(normalized)).toString();
  }

  /// Masks phone numbers, email local parts, and long account/card digits.
  static String maskPii(String input) {
    var result = input.replaceAllMapped(_emailPattern, (match) {
      final local = match.group(1) ?? '';
      final domain = match.group(2) ?? '';
      final prefix = local.isEmpty ? '*' : local.substring(0, 1);
      return '$prefix***@$domain';
    });

    result = result.replaceAllMapped(_phonePattern, (match) {
      final raw = match.group(0) ?? '';
      final digits = raw.replaceAll(RegExp(r'\D'), '');
      if (digits.length < 8) return raw;
      final tail = digits.substring(digits.length - 2);
      final cc = raw.startsWith('+') && digits.length > 10
          ? '+${digits.substring(0, digits.length - 10)}-'
          : '';
      return '${cc}XXXX-XX$tail';
    });

    result = result.replaceAllMapped(_longDigitsPattern, (match) {
      final raw = match.group(0) ?? '';
      final tail = raw.substring(raw.length - 4);
      return 'XXXX$tail';
    });

    return result;
  }

  /// Returns a safe truncated preview suitable for UI cards and logs.
  static String sanitizedPreview(String input, {int maxLength = 160}) {
    final cleaned = maskPii(
      input.trim().replaceAll(_whitespacePattern, ' '),
    );
    if (cleaned.length <= maxLength) {
      return cleaned;
    }
    return '${cleaned.substring(0, maxLength - 1)}…';
  }

  /// Masks a sender phone/header string for community threat indicators.
  static String? maskSender(String? sender) {
    if (sender == null) return null;
    final trimmed = sender.trim();
    if (trimmed.isEmpty) return null;
    return maskPii(trimmed);
  }
}
