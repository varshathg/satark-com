import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../core/privacy_utils.dart';
import '../core/satark_logger.dart';
import '../repositories/campaign_repository.dart';

/// Idempotently seeds 6 anonymized, explicitly labeled `Sample Intel`
/// [ThreatCampaign] fixtures so the Threat Radar never appears empty on first
/// launch while staying 100% honest about sample vs. live reports.
class SampleIntelSeeder {
  const SampleIntelSeeder({
    this.campaignRepo = const CampaignRepository(),
  });

  final CampaignRepository campaignRepo;

  Future<int> ensureSeeded(Session session) async {
    final now = DateTime.now().toUtc();
    var inserted = 0;

    final fixtures = <_SeedFixture>[
      _SeedFixture(
        seedKey: 'sample-sbi-kyc-sms',
        scamCategory: 'Bank / KYC Impersonation',
        title: 'Fake SBI KYC expiry SMS with lookalike link',
        samplePattern:
            'Your SBI account will be blocked in 2 hours. Complete KYC now.',
        senderPattern: '+91-XXXX-XX14',
        domainPattern: 'sbi-kyc-update.example',
        severity: 'critical',
        reportCount: 42,
        minutesAgo: 18,
      ),
      _SeedFixture(
        seedKey: 'sample-youtube-task-wa',
        scamCategory: 'Fake Job / Prepaid Task Trap',
        title: 'WhatsApp YouTube-like job offering ₹4,000/day',
        samplePattern:
            'Part-time WFH: Like 3 videos daily, earn ₹4,000. Join Telegram HR.',
        senderPattern: '+91-XXXX-XX88',
        vpaPattern: 'hr-tasks@okexample',
        severity: 'critical',
        reportCount: 67,
        minutesAgo: 35,
      ),
      _SeedFixture(
        seedKey: 'sample-dot-disconnect-call',
        scamCategory: 'Authority / Digital Arrest',
        title: 'Fake DoT / Cyber Police disconnection threat',
        samplePattern:
            'Your number is linked to illegal activity. Press 9 or face arrest.',
        senderPattern: '+91-XXXX-XX03',
        severity: 'high',
        reportCount: 29,
        minutesAgo: 72,
      ),
      _SeedFixture(
        seedKey: 'sample-courier-customs',
        scamCategory: 'Parcel / Customs Fraud',
        title: 'Fake FedEx / India Post customs clearance SMS',
        samplePattern:
            'Parcel held at customs due to illegal items. Pay fee to release.',
        domainPattern: 'customs-clear-in.example',
        severity: 'high',
        reportCount: 19,
        minutesAgo: 140,
      ),
      _SeedFixture(
        seedKey: 'sample-rbi-zip-malware',
        scamCategory: 'Malicious Attachment (.zip / .apk)',
        title: 'Disguised "RBI Statement.zip" WhatsApp lure',
        samplePattern:
            'Urgent RBI audit statement attached. Extract and open on laptop.',
        senderPattern: '+91-XXXX-XX52',
        severity: 'critical',
        reportCount: 15,
        minutesAgo: 210,
      ),
      _SeedFixture(
        seedKey: 'sample-olx-upi-qr',
        scamCategory: 'UPI / QR Collect Fraud',
        title: 'Marketplace refund QR using unverified mc=0000 handle',
        samplePattern:
            'Scan QR and enter UPI PIN to receive ₹2,500 advance refund.',
        vpaPattern: 'refund-desk@okexample',
        severity: 'high',
        reportCount: 31,
        minutesAgo: 290,
      ),
    ];

    for (final f in fixtures) {
      final hash = PrivacyUtils.sha256Hex(f.seedKey);
      final existing = await campaignRepo.findByFingerprint(session, hash);
      if (existing != null) continue;

      final seenAt = now.subtract(Duration(minutes: f.minutesAgo));
      final saved = await campaignRepo.insert(
        session,
        ThreatCampaign(
          fingerprintHash: hash,
          scamCategory: f.scamCategory,
          title: f.title,
          samplePattern: f.samplePattern,
          senderPattern: f.senderPattern,
          domainPattern: f.domainPattern,
          vpaPattern: f.vpaPattern,
          severity: f.severity,
          isSampleIntel: true,
          reportCount: f.reportCount,
          firstSeenAt: seenAt.subtract(const Duration(hours: 6)),
          lastSeenAt: seenAt,
        ),
      );

      final entityValue = f.domainPattern ?? f.vpaPattern ?? f.senderPattern;
      final entityType = f.domainPattern != null
          ? 'domain'
          : f.vpaPattern != null
          ? 'vpa'
          : 'phone_prefix';

      if (entityValue != null && saved.id != null) {
        final entityHash = PrivacyUtils.sha256Hex('$entityType:$entityValue');
        final existingEntity = await campaignRepo.findEntityByHash(
          session,
          entityHash,
        );
        if (existingEntity == null) {
          await campaignRepo.insertEntity(
            session,
            ThreatEntity(
              entityType: entityType,
              maskedValue: entityValue,
              valueHash: entityHash,
              campaignId: saved.id!,
              riskWeight: f.severity == 'critical' ? 90 : 75,
              hitCount: f.reportCount,
              lastSeenAt: seenAt,
            ),
          );
        }
      }

      inserted++;
    }

    if (inserted > 0) {
      SatarkLogger.info(
        session,
        'seeder',
        'Seeded $inserted Sample Intel threat campaigns.',
      );
    }
    return inserted;
  }
}

class _SeedFixture {
  const _SeedFixture({
    required this.seedKey,
    required this.scamCategory,
    required this.title,
    required this.samplePattern,
    required this.severity,
    required this.reportCount,
    required this.minutesAgo,
    this.senderPattern,
    this.domainPattern,
    this.vpaPattern,
  });

  final String seedKey;
  final String scamCategory;
  final String title;
  final String samplePattern;
  final String? senderPattern;
  final String? domainPattern;
  final String? vpaPattern;
  final String severity;
  final int reportCount;
  final int minutesAgo;
}
