import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:satark_client/satark_client.dart';

import '../../core/networking/client_provider.dart';
import '../../core/theme/satark_tokens.dart';
import '../../widgets/satark_state_views.dart';
import '../../widgets/satark_status_pill.dart';
import '../../widgets/satark_surface.dart';
import 'radar_providers.dart';

/// Community Threat Radar powered by PostgreSQL + Serverpod 4 live streams.
class RadarScreen extends ConsumerWidget {
  const RadarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final campaignsAsync = ref.watch(recentCampaignsProvider);
    final streamAsync = ref.watch(radarEventsStreamProvider);

    final streamLive = streamAsync.hasValue;

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(recentCampaignsProvider);
        await ref.read(recentCampaignsProvider.future);
      },
      child: ListView(
        padding: const EdgeInsets.all(SatarkTokens.s24),
        children: [
          Row(
            children: [
              Expanded(child: Text('COMMUNITY RADAR', style: text.labelSmall)),
              SatarkStatusPill(
                label: streamLive ? 'Live stream connected' : 'Connecting…',
                tone: streamLive ? SatarkTone.safe : SatarkTone.neutral,
                icon: streamLive ? Icons.sensors_rounded : Icons.sync_rounded,
              ),
            ],
          ),
          const SizedBox(height: SatarkTokens.s8),
          Text('Threat Radar', style: text.displaySmall),
          const SizedBox(height: SatarkTokens.s8),
          Text(
            'Anonymized scam patterns shared across the community. Zero personal data is stored or broadcast.',
            style: text.bodySmall,
          ),
          const SizedBox(height: SatarkTokens.s24),
          campaignsAsync.when(
            loading: () => const SatarkLoadingView(
              message: 'Loading active threat campaigns…',
            ),
            error: (e, _) => SatarkErrorView(
              message: describeSatarkError(e),
              onRetry: () => ref.invalidate(recentCampaignsProvider),
            ),
            data: (campaigns) {
              if (campaigns.isEmpty) {
                return const SatarkEmptyView(
                  icon: Icons.shield_outlined,
                  title: 'No threat campaigns yet',
                  description:
                      'Verified anonymous scam signatures will appear here in real time.',
                );
              }
              return Column(
                children: [
                  for (final campaign in campaigns) ...[
                    _CampaignCard(campaign: campaign),
                    const SizedBox(height: SatarkTokens.s12),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CampaignCard extends StatelessWidget {
  const _CampaignCard({required this.campaign});

  final ThreatCampaign campaign;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final severityTone = switch (campaign.severity.toLowerCase()) {
      'critical' => SatarkTone.critical,
      'high' => SatarkTone.caution,
      _ => SatarkTone.info,
    };

    final indicator =
        campaign.domainPattern ?? campaign.vpaPattern ?? campaign.senderPattern;

    return SatarkSurface(
      padding: const EdgeInsets.all(SatarkTokens.s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: SatarkTokens.s8,
            runSpacing: SatarkTokens.s8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SatarkStatusPill(
                label: campaign.severity.toUpperCase(),
                tone: severityTone,
              ),
              SatarkStatusPill(
                label: campaign.scamCategory,
                tone: SatarkTone.neutral,
              ),
              if (campaign.isSampleIntel)
                const SatarkStatusPill(
                  label: 'Sample Intel',
                  tone: SatarkTone.info,
                  icon: Icons.science_outlined,
                ),
            ],
          ),
          const SizedBox(height: SatarkTokens.s12),
          Text(campaign.title, style: text.titleMedium),
          const SizedBox(height: SatarkTokens.s8),
          Text(
            '"${campaign.samplePattern}"',
            style: text.bodySmall?.copyWith(fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: SatarkTokens.s12),
          Wrap(
            spacing: SatarkTokens.s16,
            runSpacing: SatarkTokens.s8,
            children: [
              Text(
                '${campaign.reportCount} reports',
                style: text.titleSmall,
              ),
              if (indicator != null)
                Text(
                  'Indicator: $indicator',
                  style: text.bodySmall,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
