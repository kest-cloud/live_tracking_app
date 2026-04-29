import 'dart:async';

import 'package:live_tracking_app/data/models/tracking_location_model.dart';

abstract class LiveTrackingDataSource {
  Stream<TrackingLocationModel> watchTrackingLocation();
}

class MockLiveTrackingDataSource implements LiveTrackingDataSource {
  @override
  Stream<TrackingLocationModel> watchTrackingLocation() async* {
    // Placeholder stream to keep architecture compile-safe before UI/feature logic.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    yield TrackingLocationModel(
      latitude: 0,
      longitude: 0,
      timestamp: DateTime.now(),
    );
  }
}
