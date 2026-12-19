import 'satark_config.dart';

/// User-safe domain validation exception for Satark inputs.
class SatarkValidationException implements Exception {
  const SatarkValidationException(this.code, this.message);

  final String code;
  final String message;

  @override
  String toString() => 'SatarkValidationException($code): $message';
}

/// Centralized input validation helpers enforced on every endpoint.
class SatarkValidators {
  const SatarkValidators._();

  static String normalizeChannel(String raw) {
    final value = raw.trim().toLowerCase();
    if (!SatarkConfig.allowedChannels.contains(value)) {
      throw SatarkValidationException(
        'INVALID_CHANNEL',
        'Unsupported channel "$raw". Allowed: '
            '${SatarkConfig.allowedChannels.join(', ')}.',
      );
    }
    return value;
  }

  static String normalizeInputType(String raw) {
    final value = raw.trim().toLowerCase();
    if (!SatarkConfig.allowedInputTypes.contains(value)) {
      throw SatarkValidationException(
        'INVALID_INPUT_TYPE',
        'Unsupported input type "$raw". Allowed: '
            '${SatarkConfig.allowedInputTypes.join(', ')}.',
      );
    }
    return value;
  }

  static String normalizeExposureLevel(String raw) {
    final value = raw.trim().toLowerCase();
    if (!SatarkConfig.allowedExposureLevels.contains(value)) {
      throw SatarkValidationException(
        'INVALID_EXPOSURE',
        'Unsupported exposure level "$raw".',
      );
    }
    return value;
  }

  static String validateContent(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      throw const SatarkValidationException(
        'EMPTY_CONTENT',
        'Please provide a message, link, QR payload, or transcript to check.',
      );
    }
    if (trimmed.length > SatarkConfig.maxContentLength) {
      throw const SatarkValidationException(
        'CONTENT_TOO_LARGE',
        'Content exceeds maximum length of '
            '${SatarkConfig.maxContentLength} characters.',
      );
    }
    return trimmed;
  }

  static int clampLimit(int? raw) {
    if (raw == null || raw <= 0) {
      return SatarkConfig.defaultRadarLimit;
    }
    if (raw > SatarkConfig.maxRadarLimit) {
      return SatarkConfig.maxRadarLimit;
    }
    return raw;
  }
}
