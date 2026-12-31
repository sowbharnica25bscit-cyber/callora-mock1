/// Captured application error or crash report.
class AppErrorReport {
  const AppErrorReport({
    required this.message,
    required this.context,
    required this.timestamp,
    this.isFatal = false,
  });

  final String message;
  final String context;
  final DateTime timestamp;
  final bool isFatal;
}

/// Privacy-conscious analytics event recorded when opted in.
class AnalyticsEvent {
  const AnalyticsEvent({
    required this.name,
    required this.timestamp,
    this.properties = const {},
  });

  final String name;
  final DateTime timestamp;
  final Map<String, Object?> properties;
}

/// Centralized contract for error handling, crash reporting, and analytics.
abstract interface class TelemetryService {
  bool get analyticsEnabled;
  set analyticsEnabled(bool value);

  void recordError(
    Object error, {
    required String context,
    bool isFatal = false,
  });

  void logEvent(
    String name, {
    Map<String, Object?> properties = const {},
  });

  List<AppErrorReport> get errorLog;
  List<AnalyticsEvent> get eventLog;
}

/// In-memory privacy-conscious [TelemetryService] that strips PII keys
/// and disables analytics by default.
class LocalTelemetryService implements TelemetryService {
  LocalTelemetryService({this.analyticsEnabled = false});

  static const Set<String> _redactedKeys = {
    'email',
    'phone',
    'phonenumber',
    'password',
    'address',
    'medicalnotes',
    'location',
  };

  @override
  bool analyticsEnabled;
  final List<AppErrorReport> _errors = [];
  final List<AnalyticsEvent> _events = [];

  @override
  void recordError(
    Object error, {
    required String context,
    bool isFatal = false,
  }) {
    _errors.add(
      AppErrorReport(
        message: error.toString(),
        context: context,
        timestamp: DateTime.now(),
        isFatal: isFatal,
      ),
    );
  }

  @override
  void logEvent(
    String name, {
    Map<String, Object?> properties = const {},
  }) {
    if (!analyticsEnabled) return;

    final sanitized = <String, Object?>{
      for (final entry in properties.entries)
        if (!_redactedKeys.contains(entry.key.toLowerCase()))
          entry.key: entry.value,
    };

    _events.add(
      AnalyticsEvent(
        name: name,
        timestamp: DateTime.now(),
        properties: sanitized,
      ),
    );
  }

  @override
  List<AppErrorReport> get errorLog => List.unmodifiable(_errors);

  @override
  List<AnalyticsEvent> get eventLog => List.unmodifiable(_events);
}
