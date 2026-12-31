import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'map_models.dart';

/// Displays community boundaries, meeting points, shelters, safe locations,
/// and active emergency incident markers.
class CommunityMapScreen extends StatefulWidget {
  const CommunityMapScreen({
    super.key,
    this.points = defaultCommunityMapPoints,
  });

  final List<CommunityMapPoint> points;

  @override
  State<CommunityMapScreen> createState() => _CommunityMapScreenState();
}

class _CommunityMapScreenState extends State<CommunityMapScreen> {
  MapPointType? _selectedType;
  CommunityMapPoint? _selectedPoint;

  @override
  void initState() {
    super.initState();
    _selectedPoint = widget.points.isNotEmpty ? widget.points.first : null;
  }

  List<CommunityMapPoint> get _visiblePoints => _selectedType == null
      ? widget.points
      : widget.points.where((p) => p.type == _selectedType).toList();

  Color _pointColor(MapPointType type) => switch (type) {
        MapPointType.meetingPoint => AppColors.primary,
        MapPointType.shelter => AppColors.secondary,
        MapPointType.safeLocation => AppColors.success,
        MapPointType.incident => AppColors.emergency,
      };

  IconData _pointIcon(MapPointType type) => switch (type) {
        MapPointType.meetingPoint => Icons.groups_outlined,
        MapPointType.shelter => Icons.night_shelter_outlined,
        MapPointType.safeLocation => Icons.verified_user_outlined,
        MapPointType.incident => Icons.warning_amber_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final visible = _visiblePoints;

    return Scaffold(
      appBar: AppBar(title: const Text('Community Map')),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.xs),
                    child: ChoiceChip(
                      label: const Text('All'),
                      selected: _selectedType == null,
                      onSelected: (_) => setState(() => _selectedType = null),
                    ),
                  ),
                  ...MapPointType.values.map(
                    (type) => Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.xs),
                      child: ChoiceChip(
                        label: Text(type.label),
                        selected: _selectedType == type,
                        onSelected: (_) =>
                            setState(() => _selectedType = type),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 280,
              child: CalloraCard(
                padding: EdgeInsets.zero,
                child: LayoutBuilder(
                  builder: (context, constraints) => Stack(
                    children: [
                      CustomPaint(
                        size: Size(constraints.maxWidth, constraints.maxHeight),
                        painter: _CommunityBoundaryPainter(),
                      ),
                      ...visible.map((point) {
                        final isSelected = _selectedPoint?.id == point.id;
                        return Positioned(
                          left: (point.mapX * constraints.maxWidth) - 20,
                          top: (point.mapY * constraints.maxHeight) - 20,
                          child: Semantics(
                            button: true,
                            label: '${point.name} (${point.type.label})',
                            child: InkWell(
                              onTap: () =>
                                  setState(() => _selectedPoint = point),
                              child: Container(
                                width: isSelected ? 44 : 36,
                                height: isSelected ? 44 : 36,
                                decoration: BoxDecoration(
                                  color: _pointColor(point.type),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: isSelected ? 3 : 2,
                                  ),
                                ),
                                child: Icon(
                                  _pointIcon(point.type),
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            if (_selectedPoint != null)
              CalloraCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _pointIcon(_selectedPoint!.type),
                          color: _pointColor(_selectedPoint!.type),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            _selectedPoint!.name,
                            style: textTheme.titleMedium,
                          ),
                        ),
                        Chip(
                          label: Text(_selectedPoint!.type.label),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      _selectedPoint!.description,
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      'Coords: ${_selectedPoint!.latitude.toStringAsFixed(4)}, ${_selectedPoint!.longitude.toStringAsFixed(4)}',
                      style: textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CommunityBoundaryPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = AppColors.lightSurfaceVariant;
    canvas.drawRect(Offset.zero & size, bgPaint);

    final gridPaint = Paint()
      ..color = AppColors.lightBorder.withValues(alpha: 0.45)
      ..strokeWidth = 1;
    for (double x = 40; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 40; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final boundaryPath = Path()
      ..moveTo(size.width * 0.14, size.height * 0.18)
      ..lineTo(size.width * 0.82, size.height * 0.14)
      ..lineTo(size.width * 0.88, size.height * 0.82)
      ..lineTo(size.width * 0.18, size.height * 0.86)
      ..close();

    canvas.drawPath(
      boundaryPath,
      Paint()..color = AppColors.primary.withValues(alpha: 0.12),
    );
    canvas.drawPath(
      boundaryPath,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
