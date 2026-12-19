import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:satark_client/satark_client.dart';

import '../../core/config/app_config.dart';
import '../../core/networking/client_provider.dart';

final recentCampaignsProvider = FutureProvider<List<ThreatCampaign>>((ref) {
  final api = ref.watch(satarkClientProvider);
  return api.radar.recentCampaigns(limit: 20).timeout(AppConfig.requestTimeout);
});

final radarEventsStreamProvider = StreamProvider<RadarEvent>((ref) {
  final api = ref.watch(satarkClientProvider);
  return api.radar.watchRadar();
});
