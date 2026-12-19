import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:satark_client/satark_client.dart';

import '../../client.dart';

/// Provides the initialized Serverpod [Client] instance across Riverpod.
final satarkClientProvider = Provider<Client>((ref) => client);

/// Tracks user-selected theme preference (system / light / dark).
final themeModeDarkProvider = NotifierProvider<ThemeToggleNotifier, bool?>(
  ThemeToggleNotifier.new,
);

class ThemeToggleNotifier extends Notifier<bool?> {
  @override
  bool? build() => null; // null = follow system

  void toggle(bool currentlyDark) {
    state = !currentlyDark;
  }
}

/// Converts technical RPC/network exceptions into calm, plain-language copy.
String describeSatarkError(Object error) {
  if (error is TimeoutException) {
    return 'The server took too long to respond. Please try again.';
  }
  if (error is SocketException) {
    return 'Unable to reach Satark server. Check your connection and retry.';
  }
  final text = error.toString();
  if (text.contains('Failed host lookup') ||
      text.contains('Connection refused')) {
    return 'Cannot connect to the backend right now. Make sure the server is running.';
  }
  if (text.length > 180) {
    return '${text.substring(0, 179)}…';
  }
  return text.replaceFirst(RegExp(r'^Exception:\s*'), '');
}
