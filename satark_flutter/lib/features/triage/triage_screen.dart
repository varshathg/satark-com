import 'package:flutter/material.dart';

import '../../core/config/app_config.dart';
import '../../core/theme/satark_tokens.dart';
import '../../widgets/satark_status_pill.dart';
import '../../widgets/satark_surface.dart';

/// Step 1 Triage foundation screen.
///
/// Intentionally displays NO fake/mock verdicts. The live 6-layer forensic
/// pipeline (Rules, UPI/Email protocol, RDAP/URLhaus, Syndicate Graph,
/// DeepSeek Agent/Vision/OCR, ElevenLabs STT) is scheduled for Step 2+.
class TriageScreen extends StatefulWidget {
  const TriageScreen({super.key});

  @override
  State<TriageScreen> createState() => _TriageScreenState();
}

class _TriageScreenState extends State<TriageScreen> {
  static const _channels = [
    ('sms', 'SMS', Icons.sms_outlined),
    ('whatsapp', 'WhatsApp', Icons.chat_bubble_outline_rounded),
    ('email', 'Email', Icons.mail_outline_rounded),
    ('qr', 'QR / UPI', Icons.qr_code_2_rounded),
    ('voice', 'Voice', Icons.mic_none_rounded),
    ('url', 'Link', Icons.link_rounded),
  ];

  String _selectedChannel = 'whatsapp';
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showStep2Notice() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Foundation ready — the live forensic analysis engine will be wired in Step 2.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(SatarkTokens.s24),
      children: [
        Text('SCAM MESSAGE TRIAGE', style: text.labelSmall),
        const SizedBox(height: SatarkTokens.s8),
        Text(
          'Check before you tap.',
          style: text.displaySmall,
        ),
        const SizedBox(height: SatarkTokens.s8),
        Text(AppConfig.tagline, style: text.bodySmall),
        const SizedBox(height: SatarkTokens.s24),
        SatarkSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('CHANNEL', style: text.labelSmall),
              const SizedBox(height: SatarkTokens.s12),
              Wrap(
                spacing: SatarkTokens.s8,
                runSpacing: SatarkTokens.s8,
                children: [
                  for (final (id, label, icon) in _channels)
                    ChoiceChip(
                      selected: _selectedChannel == id,
                      avatar: Icon(icon, size: 16),
                      label: Text(label),
                      onSelected: (_) {
                        setState(() => _selectedChannel = id);
                      },
                    ),
                ],
              ),
              const SizedBox(height: SatarkTokens.s20),
              TextField(
                controller: _controller,
                maxLines: 6,
                minLines: 4,
                decoration: InputDecoration(
                  hintText: _hintFor(_selectedChannel),
                ),
              ),
              const SizedBox(height: SatarkTokens.s16),
              Wrap(
                spacing: SatarkTokens.s12,
                runSpacing: SatarkTokens.s12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: _showStep2Notice,
                    icon: const Icon(Icons.shield_outlined, size: 18),
                    label: const Text('Analyze in Step 2'),
                  ),
                  const SatarkStatusPill(
                    label: 'Pipeline pending Step 2',
                    tone: SatarkTone.info,
                    icon: Icons.construction_rounded,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: SatarkTokens.s20),
        SatarkSurface(
          child: Wrap(
            spacing: SatarkTokens.s24,
            runSpacing: SatarkTokens.s12,
            children: [
              _HelpChip(
                label: 'Lost money already?',
                value: 'Call ${AppConfig.cyberHelpline}',
                icon: Icons.call_outlined,
              ),
              const _HelpChip(
                label: 'Financial fraud portal',
                value: AppConfig.cybercrimePortal,
                icon: Icons.public_outlined,
              ),
              const _HelpChip(
                label: 'Suspicious call / SMS',
                value: 'Chakshu (${AppConfig.chakshuPortal})',
                icon: Icons.report_gmailerrorred_outlined,
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _hintFor(String channel) => switch (channel) {
    'whatsapp' =>
      'Paste a suspicious WhatsApp or Telegram message / conversation thread…',
    'sms' => 'Paste the SMS text and optional sender header…',
    'email' =>
      'Paste email body and optional raw headers (SPF / DKIM / Reply-To)…',
    'qr' => 'Paste a decoded upi://pay link or upload a QR image in Step 2…',
    'voice' =>
      'Describe what the caller said — ElevenLabs STT connects in Step 3…',
    _ => 'Paste a suspicious URL (Satark never opens phishing links directly)…',
  };
}

class _HelpChip extends StatelessWidget {
  const _HelpChip({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: SatarkTokens.emerald),
        const SizedBox(width: SatarkTokens.s8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: text.bodySmall),
            Text(value, style: text.titleSmall),
          ],
        ),
      ],
    );
  }
}
