import 'package:flutter_test/flutter_test.dart';

import 'package:callora/core/services/offline_cache_service.dart';

void main() {
  test('LocalOfflineCacheService saves, restores, and clears snapshots',
      () async {
    final service = LocalOfflineCacheService();
    expect(await service.loadSnapshot(), isNull);

    final cachedAt = DateTime(2026, 12, 31, 10, 0);
    final snapshot = OfflineCacheSnapshot(
      communityName: 'Oakridge Residents',
      communitySummary: '142 members across Blocks A-C',
      emergencyContacts: const ['112 National Emergency', '108 Ambulance'],
      recentAnnouncements: const ['Monthly Safety Briefing'],
      incidentInstructions: const ['Assemble at North Park Gate'],
      cachedAt: cachedAt,
    );

    await service.saveSnapshot(snapshot);
    final restored = await service.loadSnapshot();

    expect(restored, isNotNull);
    expect(restored!.communityName, 'Oakridge Residents');
    expect(restored.emergencyContacts, hasLength(2));
    expect(restored.incidentInstructions.first, 'Assemble at North Park Gate');
    expect(restored.isStaleAt(cachedAt.add(const Duration(hours: 2))), isFalse);
    expect(restored.isStaleAt(cachedAt.add(const Duration(hours: 25))), isTrue);

    await service.clear();
    expect(await service.loadSnapshot(), isNull);
  });
}
