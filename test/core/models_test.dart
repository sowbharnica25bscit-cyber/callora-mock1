import 'package:flutter_test/flutter_test.dart';

import 'package:callora/core/models/core_models.dart';
import 'package:callora/core/models/feature_registry.dart';
import 'package:callora/core/models/user_role.dart';

void main() {
  group('UserRole permissions', () {
    test('member has read/personal permissions only', () {
      expect(UserRole.member.canPostAnnouncements, isFalse);
      expect(UserRole.member.canBroadcastAlerts, isFalse);
      expect(UserRole.member.canManageCommunity, isFalse);
      expect(UserRole.member.canManageRoles, isFalse);
    });

    test('coordinator can manage community, alerts, and announcements', () {
      expect(UserRole.coordinator.canPostAnnouncements, isTrue);
      expect(UserRole.coordinator.canBroadcastAlerts, isTrue);
      expect(UserRole.coordinator.canManageCommunity, isTrue);
      expect(UserRole.coordinator.canManageRoles, isFalse);
    });

    test('admin has all permissions including role management', () {
      expect(UserRole.admin.canPostAnnouncements, isTrue);
      expect(UserRole.admin.canBroadcastAlerts, isTrue);
      expect(UserRole.admin.canManageCommunity, isTrue);
      expect(UserRole.admin.canManageRoles, isTrue);
    });
  });

  group('Core models', () {
    test('calloraCoreFeatures lists all 7 core features', () {
      expect(calloraCoreFeatures.length, 7);
      final ids = calloraCoreFeatures.map((f) => f.id).toSet();
      expect(
        ids,
        containsAll([
          'community_management',
          'member_profiles',
          'emergency_contacts',
          'alerts',
          'announcements',
          'location_sharing',
          'rbac',
        ]),
      );
    });

    test('LocationShareSession evaluates expiration accurately', () {
      final start = DateTime(2026, 12, 31, 10, 0);
      final expires = start.add(const Duration(minutes: 30));
      final session = LocationShareSession(
        id: 'loc-1',
        memberId: 'mem-1',
        startedAt: start,
        expiresAt: expires,
        sharedWithCommunityId: 'com-1',
      );

      expect(session.isExpiredAt(start.add(const Duration(minutes: 10))), isFalse);
      expect(session.isExpiredAt(start.add(const Duration(minutes: 31))), isTrue);
    });
  });
}
