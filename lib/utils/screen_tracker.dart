import 'package:firebase_analytics/firebase_analytics.dart';

class ScreenTracker {
  static DateTime? _startTime;

  static void start(String screenName) {
    _startTime = DateTime.now();
  }

  static void stop(String screenName) {
    if (_startTime == null) return;

    final duration = DateTime.now().difference(_startTime!);

    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;

    final formattedTime = "$minutes:${seconds.toString().padLeft(2, '0')}";

    FirebaseAnalytics.instance.logEvent(
      name: "screen_time",
      parameters: {
        "screen": screenName,
        "time": formattedTime, // e.g. 2:05
      },
    );

  }
}
