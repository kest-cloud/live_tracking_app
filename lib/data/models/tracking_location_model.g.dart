// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracking_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrackingLocationModel _$TrackingLocationModelFromJson(
  Map<String, dynamic> json,
) => _TrackingLocationModel(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  timestamp: DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$TrackingLocationModelToJson(
  _TrackingLocationModel instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'timestamp': instance.timestamp.toIso8601String(),
};
