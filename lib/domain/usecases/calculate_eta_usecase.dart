import 'dart:math';

import 'package:google_maps_flutter/google_maps_flutter.dart';

class CalculateEtaUseCase {
  const CalculateEtaUseCase({this.averageSpeedKmPerHour = 30});

  final double averageSpeedKmPerHour;

  int call({required LatLng currentPosition, required List<LatLng> route}) {
    final distanceKm = _remainingRouteDistanceKm(
      currentPosition: currentPosition,
      route: route,
    );
    if (distanceKm <= 0 || averageSpeedKmPerHour <= 0) {
      return 0;
    }

    final etaMinutes = (distanceKm / averageSpeedKmPerHour) * 60;
    return etaMinutes.ceil();
  }

  double _remainingRouteDistanceKm({
    required LatLng currentPosition,
    required List<LatLng> route,
  }) {
    if (route.length < 2) {
      return 0;
    }

    var nearestSegmentStartIndex = 0;
    var nearestT = 0.0;
    var minDistanceSquared = double.infinity;

    for (var index = 0; index < route.length - 1; index++) {
      final segmentStart = route[index];
      final segmentEnd = route[index + 1];
      final projection = _projectPointOntoSegment(
        point: currentPosition,
        segmentStart: segmentStart,
        segmentEnd: segmentEnd,
      );

      if (projection.distanceSquared < minDistanceSquared) {
        minDistanceSquared = projection.distanceSquared;
        nearestSegmentStartIndex = index;
        nearestT = projection.t;
      }
    }

    final segmentStart = route[nearestSegmentStartIndex];
    final segmentEnd = route[nearestSegmentStartIndex + 1];
    final projectedPoint = LatLng(
      segmentStart.latitude + (segmentEnd.latitude - segmentStart.latitude) * nearestT,
      segmentStart.longitude +
          (segmentEnd.longitude - segmentStart.longitude) * nearestT,
    );

    var remainingDistanceKm = _haversineDistanceKm(projectedPoint, segmentEnd);
    for (var index = nearestSegmentStartIndex + 1; index < route.length - 1; index++) {
      remainingDistanceKm += _haversineDistanceKm(route[index], route[index + 1]);
    }

    return remainingDistanceKm;
  }

  _SegmentProjection _projectPointOntoSegment({
    required LatLng point,
    required LatLng segmentStart,
    required LatLng segmentEnd,
  }) {
    final startX = segmentStart.longitude;
    final startY = segmentStart.latitude;
    final endX = segmentEnd.longitude;
    final endY = segmentEnd.latitude;
    final pointX = point.longitude;
    final pointY = point.latitude;

    final deltaX = endX - startX;
    final deltaY = endY - startY;
    final segmentLengthSquared = deltaX * deltaX + deltaY * deltaY;

    if (segmentLengthSquared == 0) {
      final dx = pointX - startX;
      final dy = pointY - startY;
      return _SegmentProjection(t: 0, distanceSquared: dx * dx + dy * dy);
    }

    final dotProduct = (pointX - startX) * deltaX + (pointY - startY) * deltaY;
    final t = (dotProduct / segmentLengthSquared).clamp(0.0, 1.0);
    final projectedX = startX + deltaX * t;
    final projectedY = startY + deltaY * t;
    final dx = pointX - projectedX;
    final dy = pointY - projectedY;

    return _SegmentProjection(t: t, distanceSquared: dx * dx + dy * dy);
  }

  double _haversineDistanceKm(LatLng start, LatLng end) {
    const earthRadiusKm = 6371.0;
    final lat1 = _degreesToRadians(start.latitude);
    final lat2 = _degreesToRadians(end.latitude);
    final deltaLat = _degreesToRadians(end.latitude - start.latitude);
    final deltaLng = _degreesToRadians(end.longitude - start.longitude);

    final a =
        sin(deltaLat / 2) * sin(deltaLat / 2) +
        cos(lat1) * cos(lat2) * sin(deltaLng / 2) * sin(deltaLng / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadiusKm * c;
  }

  double _degreesToRadians(double degrees) => degrees * (pi / 180);
}

class _SegmentProjection {
  _SegmentProjection({required this.t, required this.distanceSquared});

  final double t;
  final double distanceSquared;
}
