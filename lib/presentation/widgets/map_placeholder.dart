import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:live_tracking_app/core/services/map_service.dart';

class LiveTrackingMap extends StatefulWidget {
  const LiveTrackingMap({
    required this.initialCameraPosition,
    required this.riderPosition,
    required this.followRiderCamera,
    required this.markers,
    required this.polylines,
    required this.mapService,
    required this.onMapCreated,
    super.key,
  });

  final LatLng riderPosition;
  final CameraPosition initialCameraPosition;
  final bool followRiderCamera;
  final Set<Marker> markers;
  final Set<Polyline> polylines;
  final MapService mapService;
  final void Function(GoogleMapController) onMapCreated;

  @override
  State<LiveTrackingMap> createState() => _LiveTrackingMapState();
}

class _LiveTrackingMapState extends State<LiveTrackingMap> {
  GoogleMapController? _mapController;

  @override
  void didUpdateWidget(covariant LiveTrackingMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.followRiderCamera &&
        oldWidget.riderPosition != widget.riderPosition) {
      final startPoint = MapService.predefinedRoute.first;
      final riderPoint = widget.riderPosition;

      final bounds = LatLngBounds(
        southwest: LatLng(
          startPoint.latitude < riderPoint.latitude
              ? startPoint.latitude
              : riderPoint.latitude,
          startPoint.longitude < riderPoint.longitude
              ? startPoint.longitude
              : riderPoint.longitude,
        ),
        northeast: LatLng(
          startPoint.latitude > riderPoint.latitude
              ? startPoint.latitude
              : riderPoint.latitude,
          startPoint.longitude > riderPoint.longitude
              ? startPoint.longitude
              : riderPoint.longitude,
        ),
      );

      _mapController?.animateCamera(CameraUpdate.newLatLngBounds(bounds, 80));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final mapStyle = widget.mapService.getMapStyle(isDarkMode);

    return GoogleMap(
      initialCameraPosition: widget.initialCameraPosition,
      onMapCreated: (controller) {
        _mapController = controller;
        widget.onMapCreated(controller);
      },
      style: mapStyle,
      markers: widget.markers,
      polylines: widget.polylines,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
    );
  }
}
