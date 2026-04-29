import 'package:live_tracking_app/domain/entities/tracking_location.dart';

abstract class LiveTrackingRepository {
  Stream<TrackingLocation> watchTrackingLocation();
}
