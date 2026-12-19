import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Data-access layer for [ScamScan] records.
class ScanRepository {
  const ScanRepository();

  Future<ScamScan> insert(Session session, ScamScan scan) {
    return ScamScan.db.insertRow(session, scan);
  }

  Future<ScamScan?> findById(Session session, int id) {
    return ScamScan.db.findById(session, id);
  }

  Future<List<ScamScan>> listForUser(
    Session session,
    String userId, {
    int limit = 25,
    int offset = 0,
  }) {
    return ScamScan.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit,
      offset: offset,
    );
  }
}
