import 'package:live_tracking_app/data/datasources/live_tracking_datasource.dart';
import 'package:live_tracking_app/data/models/tracking_location_model.dart';
import 'package:live_tracking_app/domain/entities/tracking_location.dart';
import 'package:live_tracking_app/domain/repositories/live_tracking_repository.dart';

class LiveTrackingRepositoryImpl implements LiveTrackingRepository {
  const LiveTrackingRepositoryImpl(this._dataSource);

  final LiveTrackingDataSource _dataSource;

  @override
  Stream<TrackingLocation> watchTrackingLocation() {
    return _dataSource.watchTrackingLocation().map((model) => model.toEntity());
  }
}
