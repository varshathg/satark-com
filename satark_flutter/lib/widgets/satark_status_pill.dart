import 'package:flutter/material.dart';

import '../core/theme/satark_tokens.dart';

enum SatarkTone { neutral, safe, caution, critical, info }

/// Minimal semantic badge pill used for risk severity, live status, and tags.
class SatarkStatusPill extends StatelessWidget {
  const SatarkStatusPill({
    super.key,
    required this.label,
    this.tone = SatarkTone.neutral,
    this.icon,
  });

  final String label;
  final SatarkTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final (fg, bg) = switch (tone) {
      SatarkTone.safe => (
        SatarkTokens.emerald,
        isDark ? SatarkTokens.emeraldSoftDark : SatarkTokens.emeraldSoftLight,
      ),
      SatarkTone.critical => (
        SatarkTokens.coral,
        isDark ? SatarkTokens.coralSoftDark : SatarkTokens.coralSoftLight,
      ),
      SatarkTone.caution => (
        SatarkTokens.amber,
        isDark ? SatarkTokens.amberSoftDark : SatarkTokens.amberSoftLight,
      ),
      SatarkTone.info => (
        isDark ? const Color(0xFF60A5FA) : SatarkTokens.cobalt,
        isDark ? SatarkTokens.cobaltSoftDark : SatarkTokens.cobaltSoftLight,
      ),
      SatarkTone.neutral => (
        isDark ? SatarkTokens.darkMuted : SatarkTokens.lightMuted,
        isDark ? SatarkTokens.darkSurfaceAlt : SatarkTokens.lightSurfaceAlt,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: SatarkTokens.s12,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(SatarkTokens.rPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: fg),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
