import 'package:flutter/widgets.dart';

/// Responsive breakpoint classification for Satark's adaptive shell.
enum ScreenSize { compact, medium, expanded }

class Breakpoints {
  const Breakpoints._();

  static const double medium = 640;
  static const double expanded = 1024;

  static ScreenSize of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= expanded) return ScreenSize.expanded;
    if (width >= medium) return ScreenSize.medium;
    return ScreenSize.compact;
  }
}
