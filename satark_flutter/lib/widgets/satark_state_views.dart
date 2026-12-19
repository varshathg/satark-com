import 'package:flutter/material.dart';

import '../core/theme/satark_tokens.dart';
import 'satark_surface.dart';

/// Shared calm loading state.
class SatarkLoadingView extends StatelessWidget {
  const SatarkLoadingView({super.key, this.message = 'Loading…'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(SatarkTokens.s32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.2),
            ),
            const SizedBox(height: SatarkTokens.s16),
            Text(message, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

/// Shared clean empty state.
class SatarkEmptyView extends StatelessWidget {
  const SatarkEmptyView({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.action,
  });

  final IconData icon;
  final String title;
  final String description;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final muted = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.5);
    return SatarkSurface(
      padding: const EdgeInsets.symmetric(
        horizontal: SatarkTokens.s24,
        vertical: SatarkTokens.s32,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 32, color: muted),
          const SizedBox(height: SatarkTokens.s12),
          Text(title, style: text.titleMedium, textAlign: TextAlign.center),
          const SizedBox(height: SatarkTokens.s8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Text(
              description,
              style: text.bodySmall,
              textAlign: TextAlign.center,
            ),
          ),
          if (action != null) ...[
            const SizedBox(height: SatarkTokens.s20),
            action!,
          ],
        ],
      ),
    );
  }
}

/// Shared calm error state with retry button.
class SatarkErrorView extends StatelessWidget {
  const SatarkErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SatarkSurface(
      borderColor: SatarkTokens.coral.withValues(alpha: 0.35),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 28,
            color: SatarkTokens.coral,
          ),
          const SizedBox(height: SatarkTokens.s12),
          Text('Something went wrong', style: text.titleMedium),
          const SizedBox(height: SatarkTokens.s8),
          Text(
            message,
            style: text.bodySmall,
            textAlign: TextAlign.center,
          ),
          if (onRetry != null) ...[
            const SizedBox(height: SatarkTokens.s16),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Try again'),
            ),
          ],
        ],
      ),
    );
  }
}
