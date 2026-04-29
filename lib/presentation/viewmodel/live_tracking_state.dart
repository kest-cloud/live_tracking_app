import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'live_tracking_state.freezed.dart';

enum VehicleType { bike, motorcycle, car }

@freezed
abstract class LiveTrackingState with _$LiveTrackingState {
  const factory LiveTrackingState({
    required CameraPosition initialCameraPosition,
    required LatLng riderPosition,
    @Default(<Marker>{}) Set<Marker> markers,
    @Default(<Polyline>{}) Set<Polyline> polylines,
    @Default(true) bool followRiderCamera,
    @Default(0) int etaMinutes,
    @Default(false) bool isLoading,
    String? errorMessage,
    @Default(0.0) double currentRotation,
    @Default(VehicleType.motorcycle) VehicleType vehicleType,
    @Default(false) bool isDelivered,
  }) = _LiveTrackingState;
}
