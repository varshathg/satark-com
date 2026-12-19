import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:satark_client/satark_client.dart';

import '../../core/config/app_config.dart';
import '../../core/networking/client_provider.dart';

final systemHealthProvider = FutureProvider<SystemHealth>((ref) {
  final api = ref.watch(satarkClientProvider);
  return api.system.health().timeout(AppConfig.requestTimeout);
});

final integrationStatusesProvider = FutureProvider<List<IntegrationStatus>>((
  ref,
) {
  final api = ref.watch(satarkClientProvider);
  return api.system.integrations().timeout(AppConfig.requestTimeout);
});
