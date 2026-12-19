import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// PostgreSQL TTL cache for external threat-intelligence lookups
/// (RDAP, URLhaus, Safe Browsing, VirusTotal, SerpAPI, Firecrawl).
class IntelCacheRepository {
  const IntelCacheRepository();

  Future<IntelCache?> getFresh(Session session, String cacheKey) async {
    final row = await IntelCache.db.findFirstRow(
      session,
      where: (t) => t.cacheKey.equals(cacheKey),
    );
    if (row == null) return null;
    if (row.expiresAt.isBefore(DateTime.now().toUtc())) {
      return null;
    }
    return row;
  }

  Future<IntelCache> upsert(
    Session session, {
    required String cacheKey,
    required String provider,
    required String payloadJson,
    required Duration ttl,
  }) async {
    final now = DateTime.now().toUtc();
    final existing = await IntelCache.db.findFirstRow(
      session,
      where: (t) => t.cacheKey.equals(cacheKey),
    );
    if (existing != null) {
      return IntelCache.db.updateRow(
        session,
        existing.copyWith(
          provider: provider,
          payloadJson: payloadJson,
          expiresAt: now.add(ttl),
        ),
      );
    }
    return IntelCache.db.insertRow(
      session,
      IntelCache(
        cacheKey: cacheKey,
        provider: provider,
        payloadJson: payloadJson,
        expiresAt: now.add(ttl),
        createdAt: now,
      ),
    );
  }
}
