import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Data-access layer for [ThreatCampaign] and [ThreatEntity] syndicate graph.
class CampaignRepository {
  const CampaignRepository();

  Future<List<ThreatCampaign>> listRecent(
    Session session, {
    int limit = 20,
    String? category,
  }) {
    return ThreatCampaign.db.find(
      session,
      where: category == null || category.trim().isEmpty
          ? null
          : (t) => t.scamCategory.equals(category.trim()),
      orderBy: (t) => t.lastSeenAt.desc(),
      limit: limit,
    );
  }

  Future<ThreatCampaign?> findByFingerprint(
    Session session,
    String fingerprintHash,
  ) {
    return ThreatCampaign.db.findFirstRow(
      session,
      where: (t) => t.fingerprintHash.equals(fingerprintHash),
    );
  }

  Future<ThreatCampaign> insert(Session session, ThreatCampaign campaign) {
    return ThreatCampaign.db.insertRow(session, campaign);
  }

  Future<ThreatCampaign> update(Session session, ThreatCampaign campaign) {
    return ThreatCampaign.db.updateRow(session, campaign);
  }

  Future<ThreatEntity?> findEntityByHash(Session session, String valueHash) {
    return ThreatEntity.db.findFirstRow(
      session,
      where: (t) => t.valueHash.equals(valueHash),
    );
  }

  Future<ThreatEntity> insertEntity(Session session, ThreatEntity entity) {
    return ThreatEntity.db.insertRow(session, entity);
  }

  Future<int> countAll(Session session) {
    return ThreatCampaign.db.count(session);
  }
}
