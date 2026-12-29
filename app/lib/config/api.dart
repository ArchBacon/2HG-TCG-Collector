// Copyright 2026 Christian Delicaat. All rights reserved.

/// Where the API lives. Compiled into the app, so nothing here is secret.
abstract final class Api {
  static const _liveUrl = 'https://app.2hg.nl';

  /// Set with `--dart-define=API_URL=...` to use another API, e.g. a local one: `http://10.0.2.2:8000`
  /// on the Android emulator (the host machine), or `http://localhost:8000` on a real phone with
  /// `adb reverse tcp:8000 tcp:8000`. Taken as is, for every flavor.
  static const _overrideUrl = String.fromEnvironment('API_URL');

  /// The [_overrideUrl] when given, otherwise the live API, for every flavor.
  static String get baseUrl {
    if (_overrideUrl.isNotEmpty) return _overrideUrl.replaceFirst(RegExp(r'/+$'), ''); // Paths are appended with a "/"
    return _liveUrl;
  }
}
