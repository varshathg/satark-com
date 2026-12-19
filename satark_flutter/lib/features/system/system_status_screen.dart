import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/networking/client_provider.dart';
import '../../core/theme/satark_tokens.dart';
import '../../widgets/satark_state_views.dart';
import '../../widgets/satark_status_pill.dart';
import '../../widgets/satark_surface.dart';
import 'system_providers.dart';

/// Displays live backend health and safe boolean readiness for external APIs.
class SystemStatusScreen extends ConsumerWidget {
  const SystemStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final healthAsync = ref.watch(systemHealthProvider);
    final integrationsAsync = ref.watch(integrationStatusesProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(systemHealthProvider);
        ref.invalidate(integrationStatusesProvider);
        await Future.wait([
          ref.read(systemHealthProvider.future),
          ref.read(integrationStatusesProvider.future),
        ]);
      },
      child: ListView(
        padding: const EdgeInsets.all(SatarkTokens.s24),
        children: [
          Text('SYSTEM & READINESS', style: text.labelSmall),
          const SizedBox(height: SatarkTokens.s8),
          Text('Platform Health', style: text.displaySmall),
          const SizedBox(height: SatarkTokens.s8),
          Text(
            'Live Serverpod backend status and secret-free integration readiness.',
            style: text.bodySmall,
          ),
          const SizedBox(height: SatarkTokens.s24),
          healthAsync.when(
            loading: () => const SatarkLoadingView(
              message: 'Checking backend health…',
            ),
            error: (e, _) => SatarkErrorView(
              message: describeSatarkError(e),
              onRetry: () => ref.invalidate(systemHealthProvider),
            ),
            data: (health) {
              final ok = health.databaseConnected && health.status == 'ok';
              return SatarkSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(health.service, style: text.titleMedium),
                        ),
                        SatarkStatusPill(
                          label: ok ? 'Operational' : 'Degraded',
                          tone: ok ? SatarkTone.safe : SatarkTone.caution,
                          icon: ok
                              ? Icons.check_circle_outline_rounded
                              : Icons.warning_amber_rounded,
                        ),
                      ],
                    ),
                    const SizedBox(height: SatarkTokens.s16),
                    Wrap(
                      spacing: SatarkTokens.s24,
                      runSpacing: SatarkTokens.s12,
                      children: [
                        _MetaItem(
                          label: 'SERVERPOD',
                          value: 'v${health.serverpodVersion}',
                        ),
                        _MetaItem(
                          label: 'POSTGRESQL',
                          value: health.databaseConnected
                              ? 'Connected'
                              : 'Offline',
                        ),
                        _MetaItem(
                          label: 'RUN MODE',
                          value: health.mode.toUpperCase(),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: SatarkTokens.s24),
          Row(
            children: [
              Expanded(
                child: Text('INTEGRATIONS', style: text.labelSmall),
              ),
              TextButton.icon(
                onPressed: () {
                  ref.invalidate(systemHealthProvider);
                  ref.invalidate(integrationStatusesProvider);
                },
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: const Text('Refresh'),
              ),
            ],
          ),
          const SizedBox(height: SatarkTokens.s8),
          integrationsAsync.when(
            loading: () => const SatarkLoadingView(
              message: 'Loading integration readiness…',
            ),
            error: (e, _) => SatarkErrorView(
              message: describeSatarkError(e),
              onRetry: () => ref.invalidate(integrationStatusesProvider),
            ),
            data: (items) => SatarkSurface(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (var i = 0; i < items.length; i++) ...[
                    if (i > 0)
                      Divider(
                        height: 1,
                        color: Theme.of(context).dividerColor,
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: SatarkTokens.s20,
                        vertical: SatarkTokens.s16,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(items[i].name, style: text.titleSmall),
                                const SizedBox(height: 2),
                                Text(items[i].role, style: text.bodySmall),
                              ],
                            ),
                          ),
                          const SizedBox(width: SatarkTokens.s12),
                          SatarkStatusPill(
                            label: items[i].configured
                                ? 'Ready'
                                : 'Key not set',
                            tone: items[i].configured
                                ? SatarkTone.safe
                                : items[i].required
                                ? SatarkTone.caution
                                : SatarkTone.neutral,
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: text.labelSmall),
        const SizedBox(height: 4),
        Text(value, style: text.titleSmall),
      ],
    );
  }
}
