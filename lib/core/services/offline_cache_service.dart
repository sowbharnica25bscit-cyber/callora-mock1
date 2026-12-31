import 'dart:convert';

/// Cached bundle of essential Callora data available without connectivity.
class OfflineCacheSnapshot {
  const OfflineCacheSnapshot({
    required this.communityName,
    required this.communitySummary,
    required this.emergencyContacts,
    required this.recentAnnouncements,
    required this.incidentInstructions,
    required this.cachedAt,
  });

  final String communityName;
  final String communitySummary;
  final List<String> emergencyContacts;
  final List<String> recentAnnouncements;
  final List<String> incidentInstructions;
  final DateTime cachedAt;

  bool isStaleAt(
    DateTime now, {
    Duration maxAge = const Duration(hours: 24),
  }) {
    return now.difference(cachedAt) > maxAge;
  }

  Map<String, dynamic> toJson() => {
        'communityName': communityName,
        'communitySummary': communitySummary,
        'emergencyContacts': emergencyContacts,
        'recentAnnouncements': recentAnnouncements,
        'incidentInstructions': incidentInstructions,
        'cachedAt': cachedAt.toIso8601String(),
      };

  String toJsonString() => jsonEncode(toJson());

  factory OfflineCacheSnapshot.fromJson(Map<String, dynamic> json) {
    return OfflineCacheSnapshot(
      communityName: json['communityName'] as String? ?? '',
      communitySummary: json['communitySummary'] as String? ?? '',
      emergencyContacts: (json['emergencyContacts'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      recentAnnouncements:
          (json['recentAnnouncements'] as List<dynamic>? ?? [])
              .map((e) => e.toString())
              .toList(),
      incidentInstructions:
          (json['incidentInstructions'] as List<dynamic>? ?? [])
              .map((e) => e.toString())
              .toList(),
      cachedAt: DateTime.tryParse(json['cachedAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  factory OfflineCacheSnapshot.fromJsonString(String raw) {
    return OfflineCacheSnapshot.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }
}

/// Abstract local cache contract for offline-ready community data.
abstract interface class OfflineCacheService {
  Future<void> saveSnapshot(OfflineCacheSnapshot snapshot);
  Future<OfflineCacheSnapshot?> loadSnapshot();
  Future<void> clear();
}

/// In-memory implementation backed by serialized JSON for fidelity.
class LocalOfflineCacheService implements OfflineCacheService {
  String? _serialized;

  @override
  Future<void> saveSnapshot(OfflineCacheSnapshot snapshot) async {
    _serialized = snapshot.toJsonString();
  }

  @override
  Future<OfflineCacheSnapshot?> loadSnapshot() async {
    if (_serialized == null) return null;
    return OfflineCacheSnapshot.fromJsonString(_serialized!);
  }

  @override
  Future<void> clear() async {
    _serialized = null;
  }
}
