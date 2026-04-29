import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:live_tracking_app/core/services/location_service.dart';
import 'package:live_tracking_app/core/services/location_stream_service.dart';
import 'package:live_tracking_app/core/services/map_service.dart';
import 'package:live_tracking_app/data/datasources/live_tracking_datasource.dart';
import 'package:live_tracking_app/data/repositories/live_tracking_repository_impl.dart';
import 'package:live_tracking_app/domain/repositories/live_tracking_repository.dart';
import 'package:live_tracking_app/domain/usecases/calculate_eta_usecase.dart';
import 'package:live_tracking_app/domain/usecases/watch_live_tracking_usecase.dart';

final locationServiceProvider = Provider<LocationService>(
  (ref) => LocationServiceImpl(),
);

final mapServiceProvider = Provider<MapService>((ref) => MapService());
final locationStreamServiceProvider = Provider<LocationStreamService>(
  (ref) => LocationStreamService(),
);

final liveTrackingDataSourceProvider = Provider<LiveTrackingDataSource>(
  (ref) => MockLiveTrackingDataSource(),
);

final liveTrackingRepositoryProvider = Provider<LiveTrackingRepository>(
  (ref) =>
      LiveTrackingRepositoryImpl(ref.watch(liveTrackingDataSourceProvider)),
);

final watchLiveTrackingUseCaseProvider = Provider<WatchLiveTrackingUseCase>(
  (ref) => WatchLiveTrackingUseCase(ref.watch(liveTrackingRepositoryProvider)),
);

final calculateEtaUseCaseProvider = Provider<CalculateEtaUseCase>(
  (ref) => const CalculateEtaUseCase(averageSpeedKmPerHour: 30),
);
