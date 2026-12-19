import 'package:flutter/material.dart';

import '../core/theme/satark_tokens.dart';

/// Clean hairline card container consistent across every Satark screen.
class SatarkSurface extends StatelessWidget {
  const SatarkSurface({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(SatarkTokens.s20),
    this.onTap,
    this.backgroundColor,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(SatarkTokens.rLg);
    final content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? scheme.surface,
        borderRadius: radius,
        border: Border.all(color: borderColor ?? scheme.outline),
      ),
      child: child,
    );

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: content,
      ),
    );
  }
}
