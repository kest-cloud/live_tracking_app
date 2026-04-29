import 'package:live_tracking_app/domain/entities/tracking_location.dart';
import 'package:live_tracking_app/domain/repositories/live_tracking_repository.dart';

class WatchLiveTrackingUseCase {
  const WatchLiveTrackingUseCase(this._repository);

  final LiveTrackingRepository _repository;

  Stream<TrackingLocation> call() => _repository.watchTrackingLocation();
}
