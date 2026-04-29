// ignore_for_file: deprecated_member_use

import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:live_tracking_app/core/constants/map_styles.dart';
import 'package:live_tracking_app/presentation/viewmodel/live_tracking_state.dart';

class MapService {
  CameraPosition initialCameraPosition() {
    return const CameraPosition(target: LatLng(39.0, -76.85), zoom: 9.5);
  }

  static const LatLng riderLocation = LatLng(38.8977, -77.0365);
  static const LatLng destinationLocation = LatLng(39.3643, -76.6119);
  static const List<LatLng> predefinedRoute = <LatLng>[
    LatLng(38.8977, -77.0365),
    LatLng(38.9072, -77.0369),
    LatLng(38.9500, -76.9500),
    LatLng(39.0000, -76.9000),
    LatLng(39.0500, -76.8500),
    LatLng(39.1000, -76.8000),
    LatLng(39.1500, -76.7500),
    LatLng(39.2000, -76.7000),
    LatLng(39.2500, -76.6500),
    LatLng(39.2904, -76.6122),
    LatLng(39.3200, -76.6100),
    LatLng(39.3643, -76.6119),
  ];

  BitmapDescriptor? _bikeIcon;
  BitmapDescriptor? _motorcycleIcon;
  BitmapDescriptor? _carIcon;

  Future<void> initializeIcons() async {
    _bikeIcon = await _getBicycleMarker();
    _motorcycleIcon = await _getBytesFromAsset('assets/images/bike.png', 160);
    _carIcon = await _getBytesFromAsset('assets/images/car.png', 180);
  }

  Future<BitmapDescriptor> _getBytesFromAsset(String path, int width) async {
    final ByteData data = await rootBundle.load(path);
    final ui.Codec codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
      targetWidth: width,
    );
    final ui.FrameInfo fi = await codec.getNextFrame();
    final ui.Image image = fi.image;

    // Remove white background programmatically
    final ui.PictureRecorder recorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(recorder);
    final Paint paint = Paint()
      ..colorFilter = const ColorFilter.matrix(<double>[
        1,
        0,
        0,
        0,
        0,
        0,
        1,
        0,
        0,
        0,
        0,
        0,
        1,
        0,
        0,
        -1,
        -1,
        -1,
        1,
        255,
      ]);

    canvas.drawImage(image, Offset.zero, paint);

    final ui.Image filteredImage = await recorder.endRecording().toImage(
      image.width,
      image.height,
    );

    final ByteData? bytes = await filteredImage.toByteData(
      format: ui.ImageByteFormat.png,
    );

    return BitmapDescriptor.fromBytes(
      bytes!.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
    );
  }

  Future<BitmapDescriptor> _getBicycleMarker() async {
    const double size = 120.0;
    final ui.PictureRecorder recorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(recorder);

    final Paint framePaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final Paint seatPaint = Paint()..color = Colors.black;

    // Draw Top-down Bicycle
    // Main frame
    canvas.drawLine(
      const Offset(size / 2, size / 4),
      const Offset(size / 2, size * 0.75),
      framePaint,
    );
    // Handlebars
    canvas.drawLine(
      const Offset(size / 2 - 20, size / 4 + 10),
      const Offset(size / 2 + 20, size / 4 + 10),
      framePaint,
    );
    // Seat
    canvas.drawRRect(
      RRect.fromLTRBR(
        size / 2 - 5,
        size / 2,
        size / 2 + 5,
        size / 2 + 15,
        const Radius.circular(2),
      ),
      seatPaint,
    );
    // Wheels (top-down view showing just edges)
    final Paint wheelPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 3;
    canvas.drawLine(
      const Offset(size / 2, size / 4 - 5),
      const Offset(size / 2, size / 4 + 5),
      wheelPaint,
    );
    canvas.drawLine(
      const Offset(size / 2, size * 0.75 - 5),
      const Offset(size / 2, size * 0.75 + 5),
      wheelPaint,
    );

    final ui.Image img = await recorder.endRecording().toImage(
      size.toInt(),
      size.toInt(),
    );
    final ByteData? data = await img.toByteData(format: ui.ImageByteFormat.png);
    return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }

  Marker riderMarker(
    LatLng riderPosition, {
    double rotation = 0,
    VehicleType vehicleType = VehicleType.bike,
  }) {
    BitmapDescriptor icon;
    switch (vehicleType) {
      case VehicleType.bike:
        icon =
            _bikeIcon ??
            BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
        break;
      case VehicleType.motorcycle:
        icon =
            _motorcycleIcon ??
            BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange);
        break;
      case VehicleType.car:
        icon =
            _carIcon ??
            BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen);
        break;
    }

    return Marker(
      markerId: const MarkerId('rider_marker'),
      position: riderPosition,
      rotation: rotation,
      anchor: const Offset(0.5, 0.5),
      icon: icon,
      infoWindow: const InfoWindow(title: 'Rider'),
    );
  }

  Marker destinationMarker() {
    return const Marker(
      markerId: MarkerId('destination_marker'),
      position: destinationLocation,
      anchor: Offset(0.5, 1.0),
      icon: BitmapDescriptor.defaultMarker,
      infoWindow: InfoWindow(title: 'Destination'),
    );
  }

  Polyline coveredRoutePolyline(List<LatLng> coveredPoints) {
    return Polyline(
      polylineId: const PolylineId('covered_route'),
      points: coveredPoints,
      color: Colors.white,
      width: 5,
      jointType: JointType.round,
      startCap: Cap.roundCap,
      endCap: Cap.roundCap,
    );
  }

  Polyline remainingRoutePolyline(List<LatLng> remainingPoints) {
    return Polyline(
      polylineId: const PolylineId('remaining_route'),
      points: remainingPoints,
      color: const Color(0xFFFF4D00),
      width: 5,
      jointType: JointType.round,
      startCap: Cap.roundCap,
      endCap: Cap.roundCap,
    );
  }

  double calculateBearing(LatLng start, LatLng end) {
    if (start == end) return 0.0;
    final double lat1 = start.latitude * pi / 180;
    final double lon1 = start.longitude * pi / 180;
    final double lat2 = end.latitude * pi / 180;
    final double lon2 = end.longitude * pi / 180;

    final double dLon = lon2 - lon1;
    final double y = sin(dLon) * cos(lat2);
    final double x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLon);
    final double brng = atan2(y, x);

    return (brng * 180 / pi + 360) % 360;
  }

  String getMapStyle(bool isDarkMode) {
    return isDarkMode ? MapStyles.aubergine : MapStyles.light;
  }
}
