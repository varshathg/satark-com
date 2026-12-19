import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Serverpod messaging bus for broadcasting real-time [RadarEvent] updates
/// to every connected web/mobile Threat Radar client.
class RadarBus {
  const RadarBus._();

  static const String channelName = 'satark-radar-events';

  static void publish(Session session, RadarEvent event) {
    session.messages.postMessage(channelName, event);
  }

  static Stream<RadarEvent> subscribe(Session session) {
    return session.messages.createStream<RadarEvent>(channelName);
  }
}
