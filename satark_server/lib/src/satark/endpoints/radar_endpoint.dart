import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../core/satark_errors.dart';
import '../repositories/campaign_repository.dart';
import '../services/radar_bus.dart';

/// Anonymous community Threat Radar endpoint backed by PostgreSQL +
/// real-time Serverpod 4 WebSocket streams.
class RadarEndpoint extends Endpoint {
  final CampaignRepository _campaignRepo = const CampaignRepository();

  /// Lists recent anonymized threat campaigns ordered by newest activity.
  Future<List<ThreatCampaign>> recentCampaigns(
    Session session, {
    int? limit,
    String? category,
  }) {
    final safeLimit = SatarkValidators.clampLimit(limit);
    return _campaignRepo.listRecent(
      session,
      limit: safeLimit,
      category: category,
    );
  }

  /// Streams live [RadarEvent] notifications as campaigns are reported/updated.
  Stream<RadarEvent> watchRadar(Session session) async* {
    final stream = RadarBus.subscribe(session);
    yield RadarEvent(
      eventType: 'heartbeat',
      campaignId: 0,
      title: 'Live Threat Radar connected',
      scamCategory: 'system',
      severity: 'info',
      reportCount: 0,
      isSampleIntel: false,
      timestamp: DateTime.now().toUtc(),
    );
    await for (final event in stream) {
      yield event;
    }
  }
}
