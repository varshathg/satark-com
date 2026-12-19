import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../core/satark_config.dart';
import '../core/satark_logger.dart';

/// Public read-only system health and integration readiness endpoint.
/// Never returns API key values or internal stack traces.
class SystemEndpoint extends Endpoint {
  /// Verifies server liveness and PostgreSQL connectivity.
  Future<SystemHealth> health(Session session) async {
    var dbConnected = false;
    try {
      await session.db.unsafeQuery('SELECT 1');
      dbConnected = true;
    } catch (e, st) {
      SatarkLogger.error(
        session,
        'system',
        'Database health check failed',
        exception: e,
        stackTrace: st,
      );
    }

    return SystemHealth(
      status: dbConnected ? 'ok' : 'degraded',
      service: SatarkConfig.serviceName,
      serverpodVersion: SatarkConfig.serverpodVersion,
      databaseConnected: dbConnected,
      mode: session.serverpod.runMode,
      timestamp: DateTime.now().toUtc(),
    );
  }

  /// Returns safe boolean readiness metadata for every configured integration.
  Future<List<IntegrationStatus>> integrations(Session session) async {
    return SatarkConfig.buildIntegrationStatuses(session.passwords);
  }
}
