import 'package:flutter/material.dart';

import '../../core/theme/satark_tokens.dart';
import '../../widgets/satark_state_views.dart';

/// Personal scan history screen (optional sign-in protects private records).
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(SatarkTokens.s24),
      children: [
        Text('PRIVATE VAULT', style: text.labelSmall),
        const SizedBox(height: SatarkTokens.s8),
        Text('Scan History', style: text.displaySmall),
        const SizedBox(height: SatarkTokens.s8),
        Text(
          'Anonymous scans work immediately. Sign in later to keep a private history and enable Family Circle alerts.',
          style: text.bodySmall,
        ),
        const SizedBox(height: SatarkTokens.s24),
        const SatarkEmptyView(
          icon: Icons.history_rounded,
          title: 'No saved scans yet',
          description:
              'Personal scan storage and optional sign-in will connect once the Step 2 triage pipeline is active.',
        ),
      ],
    );
  }
}
