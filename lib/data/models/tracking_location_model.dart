import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:live_tracking_app/domain/entities/tracking_location.dart';

part 'tracking_location_model.freezed.dart';
part 'tracking_location_model.g.dart';

@freezed
abstract class TrackingLocationModel with _$TrackingLocationModel {
  const factory TrackingLocationModel({
    required double latitude,
    required double longitude,
    required DateTime timestamp,
  }) = _TrackingLocationModel;

  factory TrackingLocationModel.fromJson(Map<String, dynamic> json) =>
      _$TrackingLocationModelFromJson(json);
}

extension TrackingLocationModelMapper on TrackingLocationModel {
  TrackingLocation toEntity() => TrackingLocation(
    latitude: latitude,
    longitude: longitude,
    timestamp: timestamp,
  );
}
