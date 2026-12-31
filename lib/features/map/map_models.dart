/// Categories of locations rendered on the Callora community map.
enum MapPointType {
  meetingPoint('Meeting Point'),
  shelter('Shelter'),
  safeLocation('Safe Location'),
  incident('Incident');

  const MapPointType(this.label);

  final String label;
}

/// Community location marker with coordinates and normalized map position.
class CommunityMapPoint {
  const CommunityMapPoint({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.latitude,
    required this.longitude,
    required this.mapX,
    required this.mapY,
  });

  final String id;
  final String name;
  final String description;
  final MapPointType type;
  final double latitude;
  final double longitude;
  final double mapX;
  final double mapY;
}

const List<CommunityMapPoint> defaultCommunityMapPoints = [
  CommunityMapPoint(
    id: 'mp-1',
    name: 'North Park Gate',
    description: 'Primary assembly and evacuation meeting point.',
    type: MapPointType.meetingPoint,
    latitude: 11.0168,
    longitude: 76.9558,
    mapX: 0.28,
    mapY: 0.25,
  ),
  CommunityMapPoint(
    id: 'mp-2',
    name: 'Community Hall Shelter',
    description: 'Backup power, first-aid kit, and drinking water.',
    type: MapPointType.shelter,
    latitude: 11.0175,
    longitude: 76.9571,
    mapX: 0.65,
    mapY: 0.35,
  ),
  CommunityMapPoint(
    id: 'mp-3',
    name: 'Oakridge Medical Corner',
    description: 'Verified safe location with 24/7 pharmacy access.',
    type: MapPointType.safeLocation,
    latitude: 11.0159,
    longitude: 76.9562,
    mapX: 0.42,
    mapY: 0.68,
  ),
  CommunityMapPoint(
    id: 'mp-4',
    name: 'Block C Gas Leak',
    description: 'Active incident — maintain safe distance upwind.',
    type: MapPointType.incident,
    latitude: 11.0164,
    longitude: 76.9580,
    mapX: 0.72,
    mapY: 0.72,
  ),
];
