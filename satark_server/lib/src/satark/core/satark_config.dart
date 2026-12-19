import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Reads external provider secrets strictly from Serverpod's password vault.
/// Never hardcodes credentials and never exposes secret values to clients.
class SatarkConfig {
  const SatarkConfig._();

  static const String serviceName = 'Satark (PhishGuard PS5)';
  static const String serverpodVersion = '4.2.0';

  // Secret keys expected in config/passwords.yaml (local) or
  // `serverpod cloud password set <NAME>` (production).
  static const String deepSeekKeyName = 'DEEPSEEK_API_KEY';
  static const String elevenLabsKeyName = 'ELEVENLABS_API_KEY';
  static const String serpApiKeyName = 'SERPAPI_KEY';
  static const String firecrawlKeyName = 'FIRECRAWL_API_KEY';
  static const String safeBrowsingKeyName = 'SAFE_BROWSING_KEY';
  static const String virusTotalKeyName = 'VIRUSTOTAL_KEY';

  static const int maxContentLength = 12000;
  static const int maxEmailHeadersLength = 8000;
  static const int maxRadarLimit = 50;
  static const int defaultRadarLimit = 20;

  static const Set<String> allowedChannels = {
    'sms',
    'whatsapp',
    'telegram',
    'email',
    'url',
    'qr',
    'voice',
  };

  static const Set<String> allowedInputTypes = {
    'text',
    'screenshot',
    'pdf',
    'qr',
    'voice',
  };

  static const Set<String> allowedExposureLevels = {
    'none',
    'replied',
    'clicked',
    'shared_otp',
    'paid',
  };

  /// Safely returns whether [keyName] has a non-empty secret configured.
  static bool isConfigured(Map<String, String> passwords, String keyName) {
    final value = passwords[keyName]?.trim();
    return value != null && value.isNotEmpty;
  }

  /// Returns the secret for server-side outbound API calls, or null if unset.
  static String? readSecret(Session session, String keyName) {
    final value = session.passwords[keyName]?.trim();
    if (value == null || value.isEmpty) {
      return null;
    }
    return value;
  }

  /// Builds safe, client-facing integration metadata containing NO secrets.
  static List<IntegrationStatus> buildIntegrationStatuses(
    Map<String, String> passwords,
  ) {
    return [
      IntegrationStatus(
        name: 'DeepSeek API',
        role: 'Agent reasoning, Vision OCR & document parsing',
        configured: isConfigured(passwords, deepSeekKeyName),
        required: true,
        fallbackAvailable: true,
      ),
      IntegrationStatus(
        name: 'ElevenLabs API',
        role: 'Multilingual & Hinglish voice STT/TTS',
        configured: isConfigured(passwords, elevenLabsKeyName),
        required: true,
        fallbackAvailable: true,
      ),
      IntegrationStatus(
        name: 'SerpAPI',
        role: 'Live Google scam OSINT & official domain check',
        configured: isConfigured(passwords, serpApiKeyName),
        required: false,
        fallbackAvailable: true,
      ),
      IntegrationStatus(
        name: 'Firecrawl API',
        role: 'Sandboxed URL rendering & redirect inspection',
        configured: isConfigured(passwords, firecrawlKeyName),
        required: false,
        fallbackAvailable: true,
      ),
      IntegrationStatus(
        name: 'Google Safe Browsing',
        role: 'Known phishing & social-engineering blocklist',
        configured: isConfigured(passwords, safeBrowsingKeyName),
        required: false,
        fallbackAvailable: true,
      ),
      IntegrationStatus(
        name: 'VirusTotal',
        role: 'Cached multi-engine secondary URL check',
        configured: isConfigured(passwords, virusTotalKeyName),
        required: false,
        fallbackAvailable: true,
      ),
      IntegrationStatus(
        name: 'RDAP & URLhaus',
        role: 'Zero-key domain age & malware URL feeds',
        configured: true,
        required: false,
        fallbackAvailable: true,
      ),
      IntegrationStatus(
        name: 'QR / upi://pay Parser',
        role: 'Deterministic payment intent & mc=0000 checks',
        configured: true,
        required: false,
        fallbackAvailable: true,
      ),
    ];
  }
}
