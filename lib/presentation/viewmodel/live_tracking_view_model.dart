import 'dart:math';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:live_tracking_app/core/services/location_stream_service.dart';
import 'package:live_tracking_app/core/services/map_service.dart';
import 'package:live_tracking_app/core/services/providers.dart';
import 'package:live_tracking_app/domain/usecases/calculate_eta_usecase.dart';
import 'package:live_tracking_app/presentation/viewmodel/live_tracking_state.dart';

final liveTrackingViewModelProvider =
    StateNotifierProvider<LiveTrackingViewModel, LiveTrackingState>((ref) {
      return LiveTrackingViewModel(
        mapService: ref.watch(mapServiceProvider),
        locationStreamService: ref.watch(locationStreamServiceProvider),
        calculateEtaUseCase: ref.watch(calculateEtaUseCaseProvider),
      );
    });

class LiveTrackingViewModel extends StateNotifier<LiveTrackingState> {
  LiveTrackingViewModel({
    required MapService mapService,
    required LocationStreamService locationStreamService,
    required CalculateEtaUseCase calculateEtaUseCase,
  }) : _mapService = mapService,
       _locationStreamService = locationStreamService,
       _calculateEtaUseCase = calculateEtaUseCase,
       super(
         LiveTrackingState(
           initialCameraPosition: mapService.initialCameraPosition(),
           riderPosition: MapService.riderLocation,
           isLoading: true,
         ),
       ) {
    _initializeIcons();
    _subscribeToLocationStream();
  }

  final MapService _mapService;
  final LocationStreamService _locationStreamService;
  final CalculateEtaUseCase _calculateEtaUseCase;
  StreamSubscription<LatLng>? _locationSubscription;
  Timer? _interpolationTimer;

  Future<void> _initializeIcons() async {
    try {
      await _mapService.initializeIcons();
      _setRiderState(state.riderPosition, state.currentRotation);
    } catch (e) {
      debugPrint('Error initializing icons: $e');
    }
  }

  void _subscribeToLocationStream() {
    _locationSubscription = _locationStreamService.streamRouteUpdates().listen(
      _animateTo,
      onError: (Object error, StackTrace stackTrace) {
        state = state.copyWith(errorMessage: error.toString());
      },
    );
  }

  void _animateTo(LatLng nextPosition) {
    _interpolationTimer?.cancel();
    final LatLng start = state.riderPosition;
    final double startRotation = state.currentRotation;
    final double targetRotation = _mapService.calculateBearing(
      start,
      nextPosition,
    );

    if (nextPosition == MapService.predefinedRoute.first) {
      state = state.copyWith(isDelivered: false);
    }

    var currentStep = 0;
    const int steps = 60;
    const Duration interval = Duration(milliseconds: 50);

    _interpolationTimer = Timer.periodic(interval, (timer) {
      if (currentStep >= steps) {
        timer.cancel();
        if (nextPosition == MapService.predefinedRoute.last) {
          state = state.copyWith(isDelivered: true);
        }
        return;
      }

      currentStep += 1;
      final double t = currentStep / steps;

      final LatLng interpolated = LatLng(
        _lerp(start.latitude, nextPosition.latitude, t),
        _lerp(start.longitude, nextPosition.longitude, t),
      );

      final double interpolatedRotation = _lerpRotation(
        startRotation,
        targetRotation,
        t,
      );

      _setRiderState(interpolated, interpolatedRotation);
    });
  }

  double _lerp(double start, double end, double t) => start + (end - start) * t;

  double _lerpRotation(double start, double end, double t) {
    double diff = end - start;
    if (diff > 180) diff -= 360;
    if (diff < -180) diff += 360;
    return (start + diff * t) % 360;
  }

  void _setRiderState(LatLng riderPosition, double rotation) {
    final int etaMinutes = _calculateEtaUseCase(
      currentPosition: riderPosition,
      route: MapService.predefinedRoute,
    );

    // Calculate split polylines
    final List<LatLng> route = MapService.predefinedRoute;

    // 1. Find the current segment
    // For simplicity, we find the index of the point the rider has already passed
    int lastPassedIdx = 0;
    double minDistance = double.infinity;
    for (int i = 0; i < route.length; i++) {
      final d = _distance(route[i], riderPosition);
      if (d < minDistance) {
        minDistance = d;
        lastPassedIdx = i;
      }
    }

    // Since rider moves sequentially, we can actually just find the first point
    // that is further from the start than the rider if we had distance-from-start.
    // Instead, we'll just slice the route.
    final List<LatLng> coveredPoints = [
      ...route.sublist(0, lastPassedIdx),
      riderPosition,
    ];
    final List<LatLng> remainingPoints = [
      riderPosition,
      ...route.sublist(lastPassedIdx + 1),
    ];

    state = state.copyWith(
      riderPosition: riderPosition,
      currentRotation: rotation,
      markers: {
        _mapService.riderMarker(
          riderPosition,
          rotation: rotation,
          vehicleType: state.vehicleType,
        ),
        _mapService.destinationMarker(),
      },
      polylines: {
        _mapService.coveredRoutePolyline(coveredPoints),
        _mapService.remainingRoutePolyline(remainingPoints),
      },
      etaMinutes: etaMinutes,
      errorMessage: null,
      isLoading: false,
    );
  }

  double _distance(LatLng p1, LatLng p2) {
    return pow(p1.latitude - p2.latitude, 2).toDouble() +
        pow(p1.longitude - p2.longitude, 2).toDouble();
  }

  void toggleFollowRiderCamera() {
    state = state.copyWith(followRiderCamera: !state.followRiderCamera);
  }

  void toggleVehicleType() {
    final newType = switch (state.vehicleType) {
      VehicleType.bike => VehicleType.motorcycle,
      VehicleType.motorcycle => VehicleType.car,
      VehicleType.car => VehicleType.bike,
    };
    state = state.copyWith(vehicleType: newType);
    _setRiderState(state.riderPosition, state.currentRotation);
  }

  @override
  void dispose() {
    _interpolationTimer?.cancel();
    _locationSubscription?.cancel();
    super.dispose();
  }
}
