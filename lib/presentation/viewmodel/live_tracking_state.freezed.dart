// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live_tracking_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LiveTrackingState {

 CameraPosition get initialCameraPosition; LatLng get riderPosition; Set<Marker> get markers; Set<Polyline> get polylines; bool get followRiderCamera; int get etaMinutes; bool get isLoading; String? get errorMessage; double get currentRotation; VehicleType get vehicleType; bool get isDelivered;
/// Create a copy of LiveTrackingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveTrackingStateCopyWith<LiveTrackingState> get copyWith => _$LiveTrackingStateCopyWithImpl<LiveTrackingState>(this as LiveTrackingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveTrackingState&&(identical(other.initialCameraPosition, initialCameraPosition) || other.initialCameraPosition == initialCameraPosition)&&(identical(other.riderPosition, riderPosition) || other.riderPosition == riderPosition)&&const DeepCollectionEquality().equals(other.markers, markers)&&const DeepCollectionEquality().equals(other.polylines, polylines)&&(identical(other.followRiderCamera, followRiderCamera) || other.followRiderCamera == followRiderCamera)&&(identical(other.etaMinutes, etaMinutes) || other.etaMinutes == etaMinutes)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.currentRotation, currentRotation) || other.currentRotation == currentRotation)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType)&&(identical(other.isDelivered, isDelivered) || other.isDelivered == isDelivered));
}


@override
int get hashCode => Object.hash(runtimeType,initialCameraPosition,riderPosition,const DeepCollectionEquality().hash(markers),const DeepCollectionEquality().hash(polylines),followRiderCamera,etaMinutes,isLoading,errorMessage,currentRotation,vehicleType,isDelivered);

@override
String toString() {
  return 'LiveTrackingState(initialCameraPosition: $initialCameraPosition, riderPosition: $riderPosition, markers: $markers, polylines: $polylines, followRiderCamera: $followRiderCamera, etaMinutes: $etaMinutes, isLoading: $isLoading, errorMessage: $errorMessage, currentRotation: $currentRotation, vehicleType: $vehicleType, isDelivered: $isDelivered)';
}


}

/// @nodoc
abstract mixin class $LiveTrackingStateCopyWith<$Res>  {
  factory $LiveTrackingStateCopyWith(LiveTrackingState value, $Res Function(LiveTrackingState) _then) = _$LiveTrackingStateCopyWithImpl;
@useResult
$Res call({
 CameraPosition initialCameraPosition, LatLng riderPosition, Set<Marker> markers, Set<Polyline> polylines, bool followRiderCamera, int etaMinutes, bool isLoading, String? errorMessage, double currentRotation, VehicleType vehicleType, bool isDelivered
});




}
/// @nodoc
class _$LiveTrackingStateCopyWithImpl<$Res>
    implements $LiveTrackingStateCopyWith<$Res> {
  _$LiveTrackingStateCopyWithImpl(this._self, this._then);

  final LiveTrackingState _self;
  final $Res Function(LiveTrackingState) _then;

/// Create a copy of LiveTrackingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? initialCameraPosition = null,Object? riderPosition = null,Object? markers = null,Object? polylines = null,Object? followRiderCamera = null,Object? etaMinutes = null,Object? isLoading = null,Object? errorMessage = freezed,Object? currentRotation = null,Object? vehicleType = null,Object? isDelivered = null,}) {
  return _then(_self.copyWith(
initialCameraPosition: null == initialCameraPosition ? _self.initialCameraPosition : initialCameraPosition // ignore: cast_nullable_to_non_nullable
as CameraPosition,riderPosition: null == riderPosition ? _self.riderPosition : riderPosition // ignore: cast_nullable_to_non_nullable
as LatLng,markers: null == markers ? _self.markers : markers // ignore: cast_nullable_to_non_nullable
as Set<Marker>,polylines: null == polylines ? _self.polylines : polylines // ignore: cast_nullable_to_non_nullable
as Set<Polyline>,followRiderCamera: null == followRiderCamera ? _self.followRiderCamera : followRiderCamera // ignore: cast_nullable_to_non_nullable
as bool,etaMinutes: null == etaMinutes ? _self.etaMinutes : etaMinutes // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,currentRotation: null == currentRotation ? _self.currentRotation : currentRotation // ignore: cast_nullable_to_non_nullable
as double,vehicleType: null == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as VehicleType,isDelivered: null == isDelivered ? _self.isDelivered : isDelivered // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LiveTrackingState].
extension LiveTrackingStatePatterns on LiveTrackingState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveTrackingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveTrackingState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveTrackingState value)  $default,){
final _that = this;
switch (_that) {
case _LiveTrackingState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveTrackingState value)?  $default,){
final _that = this;
switch (_that) {
case _LiveTrackingState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CameraPosition initialCameraPosition,  LatLng riderPosition,  Set<Marker> markers,  Set<Polyline> polylines,  bool followRiderCamera,  int etaMinutes,  bool isLoading,  String? errorMessage,  double currentRotation,  VehicleType vehicleType,  bool isDelivered)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveTrackingState() when $default != null:
return $default(_that.initialCameraPosition,_that.riderPosition,_that.markers,_that.polylines,_that.followRiderCamera,_that.etaMinutes,_that.isLoading,_that.errorMessage,_that.currentRotation,_that.vehicleType,_that.isDelivered);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CameraPosition initialCameraPosition,  LatLng riderPosition,  Set<Marker> markers,  Set<Polyline> polylines,  bool followRiderCamera,  int etaMinutes,  bool isLoading,  String? errorMessage,  double currentRotation,  VehicleType vehicleType,  bool isDelivered)  $default,) {final _that = this;
switch (_that) {
case _LiveTrackingState():
return $default(_that.initialCameraPosition,_that.riderPosition,_that.markers,_that.polylines,_that.followRiderCamera,_that.etaMinutes,_that.isLoading,_that.errorMessage,_that.currentRotation,_that.vehicleType,_that.isDelivered);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CameraPosition initialCameraPosition,  LatLng riderPosition,  Set<Marker> markers,  Set<Polyline> polylines,  bool followRiderCamera,  int etaMinutes,  bool isLoading,  String? errorMessage,  double currentRotation,  VehicleType vehicleType,  bool isDelivered)?  $default,) {final _that = this;
switch (_that) {
case _LiveTrackingState() when $default != null:
return $default(_that.initialCameraPosition,_that.riderPosition,_that.markers,_that.polylines,_that.followRiderCamera,_that.etaMinutes,_that.isLoading,_that.errorMessage,_that.currentRotation,_that.vehicleType,_that.isDelivered);case _:
  return null;

}
}

}

/// @nodoc


class _LiveTrackingState implements LiveTrackingState {
  const _LiveTrackingState({required this.initialCameraPosition, required this.riderPosition, final  Set<Marker> markers = const <Marker>{}, final  Set<Polyline> polylines = const <Polyline>{}, this.followRiderCamera = true, this.etaMinutes = 0, this.isLoading = false, this.errorMessage, this.currentRotation = 0.0, this.vehicleType = VehicleType.motorcycle, this.isDelivered = false}): _markers = markers,_polylines = polylines;
  

@override final  CameraPosition initialCameraPosition;
@override final  LatLng riderPosition;
 final  Set<Marker> _markers;
@override@JsonKey() Set<Marker> get markers {
  if (_markers is EqualUnmodifiableSetView) return _markers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_markers);
}

 final  Set<Polyline> _polylines;
@override@JsonKey() Set<Polyline> get polylines {
  if (_polylines is EqualUnmodifiableSetView) return _polylines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_polylines);
}

@override@JsonKey() final  bool followRiderCamera;
@override@JsonKey() final  int etaMinutes;
@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;
@override@JsonKey() final  double currentRotation;
@override@JsonKey() final  VehicleType vehicleType;
@override@JsonKey() final  bool isDelivered;

/// Create a copy of LiveTrackingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveTrackingStateCopyWith<_LiveTrackingState> get copyWith => __$LiveTrackingStateCopyWithImpl<_LiveTrackingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveTrackingState&&(identical(other.initialCameraPosition, initialCameraPosition) || other.initialCameraPosition == initialCameraPosition)&&(identical(other.riderPosition, riderPosition) || other.riderPosition == riderPosition)&&const DeepCollectionEquality().equals(other._markers, _markers)&&const DeepCollectionEquality().equals(other._polylines, _polylines)&&(identical(other.followRiderCamera, followRiderCamera) || other.followRiderCamera == followRiderCamera)&&(identical(other.etaMinutes, etaMinutes) || other.etaMinutes == etaMinutes)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.currentRotation, currentRotation) || other.currentRotation == currentRotation)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType)&&(identical(other.isDelivered, isDelivered) || other.isDelivered == isDelivered));
}


@override
int get hashCode => Object.hash(runtimeType,initialCameraPosition,riderPosition,const DeepCollectionEquality().hash(_markers),const DeepCollectionEquality().hash(_polylines),followRiderCamera,etaMinutes,isLoading,errorMessage,currentRotation,vehicleType,isDelivered);

@override
String toString() {
  return 'LiveTrackingState(initialCameraPosition: $initialCameraPosition, riderPosition: $riderPosition, markers: $markers, polylines: $polylines, followRiderCamera: $followRiderCamera, etaMinutes: $etaMinutes, isLoading: $isLoading, errorMessage: $errorMessage, currentRotation: $currentRotation, vehicleType: $vehicleType, isDelivered: $isDelivered)';
}


}

/// @nodoc
abstract mixin class _$LiveTrackingStateCopyWith<$Res> implements $LiveTrackingStateCopyWith<$Res> {
  factory _$LiveTrackingStateCopyWith(_LiveTrackingState value, $Res Function(_LiveTrackingState) _then) = __$LiveTrackingStateCopyWithImpl;
@override @useResult
$Res call({
 CameraPosition initialCameraPosition, LatLng riderPosition, Set<Marker> markers, Set<Polyline> polylines, bool followRiderCamera, int etaMinutes, bool isLoading, String? errorMessage, double currentRotation, VehicleType vehicleType, bool isDelivered
});




}
/// @nodoc
class __$LiveTrackingStateCopyWithImpl<$Res>
    implements _$LiveTrackingStateCopyWith<$Res> {
  __$LiveTrackingStateCopyWithImpl(this._self, this._then);

  final _LiveTrackingState _self;
  final $Res Function(_LiveTrackingState) _then;

/// Create a copy of LiveTrackingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? initialCameraPosition = null,Object? riderPosition = null,Object? markers = null,Object? polylines = null,Object? followRiderCamera = null,Object? etaMinutes = null,Object? isLoading = null,Object? errorMessage = freezed,Object? currentRotation = null,Object? vehicleType = null,Object? isDelivered = null,}) {
  return _then(_LiveTrackingState(
initialCameraPosition: null == initialCameraPosition ? _self.initialCameraPosition : initialCameraPosition // ignore: cast_nullable_to_non_nullable
as CameraPosition,riderPosition: null == riderPosition ? _self.riderPosition : riderPosition // ignore: cast_nullable_to_non_nullable
as LatLng,markers: null == markers ? _self._markers : markers // ignore: cast_nullable_to_non_nullable
as Set<Marker>,polylines: null == polylines ? _self._polylines : polylines // ignore: cast_nullable_to_non_nullable
as Set<Polyline>,followRiderCamera: null == followRiderCamera ? _self.followRiderCamera : followRiderCamera // ignore: cast_nullable_to_non_nullable
as bool,etaMinutes: null == etaMinutes ? _self.etaMinutes : etaMinutes // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,currentRotation: null == currentRotation ? _self.currentRotation : currentRotation // ignore: cast_nullable_to_non_nullable
as double,vehicleType: null == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as VehicleType,isDelivered: null == isDelivered ? _self.isDelivered : isDelivered // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
