import 'package:satark_server/src/satark/core/privacy_utils.dart';
import 'package:satark_server/src/satark/core/satark_config.dart';
import 'package:satark_server/src/satark/core/satark_errors.dart';
import 'package:test/test.dart';

void main() {
  group('PrivacyUtils', () {
    test('sha256Hex normalizes case and whitespace', () {
      final a = PrivacyUtils.sha256Hex('  Hello   WORLD  ');
      final b = PrivacyUtils.sha256Hex('hello world');
      expect(a, equals(b));
      expect(a.length, equals(64));
    });

    test('maskPii masks Indian phone numbers and email local parts', () {
      final masked = PrivacyUtils.maskPii(
        'Call +91 9876543210 or email rahul.sharma@example.com now.',
      );
      expect(masked, isNot(contains('9876543210')));
      expect(masked, isNot(contains('rahul.sharma')));
      expect(masked, contains('10'));
      expect(masked, contains('r***@example.com'));
    });

    test('sanitizedPreview truncates cleanly with ellipsis', () {
      final longText = 'A' * 200;
      final preview = PrivacyUtils.sanitizedPreview(longText, maxLength: 40);
      expect(preview.length, equals(40));
      expect(preview.endsWith('…'), isTrue);
    });
  });

  group('SatarkValidators', () {
    test('accepts valid channels and normalizes case', () {
      expect(SatarkValidators.normalizeChannel('  WhatsApp '), 'whatsapp');
      expect(SatarkValidators.normalizeInputType('QR'), 'qr');
      expect(SatarkValidators.normalizeExposureLevel('PAID'), 'paid');
    });

    test('rejects invalid channel and empty content', () {
      expect(
        () => SatarkValidators.normalizeChannel('fax'),
        throwsA(isA<SatarkValidationException>()),
      );
      expect(
        () => SatarkValidators.validateContent('   '),
        throwsA(isA<SatarkValidationException>()),
      );
    });

    test('clamps pagination limits safely', () {
      expect(SatarkValidators.clampLimit(null), SatarkConfig.defaultRadarLimit);
      expect(SatarkValidators.clampLimit(-5), SatarkConfig.defaultRadarLimit);
      expect(SatarkValidators.clampLimit(999), SatarkConfig.maxRadarLimit);
      expect(SatarkValidators.clampLimit(12), 12);
    });
  });

  group('SatarkConfig', () {
    test('buildIntegrationStatuses never leaks secret values', () {
      final fakeSecret = 'sk-super-secret-value-12345';
      final statuses = SatarkConfig.buildIntegrationStatuses({
        SatarkConfig.deepSeekKeyName: fakeSecret,
        SatarkConfig.elevenLabsKeyName: '   ',
      });

      final deepSeek = statuses.firstWhere((s) => s.name == 'DeepSeek API');
      final elevenLabs = statuses.firstWhere((s) => s.name == 'ElevenLabs API');
      final rdap = statuses.firstWhere((s) => s.name == 'RDAP & URLhaus');

      expect(deepSeek.configured, isTrue);
      expect(elevenLabs.configured, isFalse);
      expect(rdap.configured, isTrue);

      for (final status in statuses) {
        expect(status.toString(), isNot(contains(fakeSecret)));
        expect(status.role, isNot(contains(fakeSecret)));
      }
    });
  });
}
