// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tracking_location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrackingLocationModel {

 double get latitude; double get longitude; DateTime get timestamp;
/// Create a copy of TrackingLocationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackingLocationModelCopyWith<TrackingLocationModel> get copyWith => _$TrackingLocationModelCopyWithImpl<TrackingLocationModel>(this as TrackingLocationModel, _$identity);

  /// Serializes this TrackingLocationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackingLocationModel&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,timestamp);

@override
String toString() {
  return 'TrackingLocationModel(latitude: $latitude, longitude: $longitude, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $TrackingLocationModelCopyWith<$Res>  {
  factory $TrackingLocationModelCopyWith(TrackingLocationModel value, $Res Function(TrackingLocationModel) _then) = _$TrackingLocationModelCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, DateTime timestamp
});




}
/// @nodoc
class _$TrackingLocationModelCopyWithImpl<$Res>
    implements $TrackingLocationModelCopyWith<$Res> {
  _$TrackingLocationModelCopyWithImpl(this._self, this._then);

  final TrackingLocationModel _self;
  final $Res Function(TrackingLocationModel) _then;

/// Create a copy of TrackingLocationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? timestamp = null,}) {
  return _then(_self.copyWith(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackingLocationModel].
extension TrackingLocationModelPatterns on TrackingLocationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackingLocationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackingLocationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackingLocationModel value)  $default,){
final _that = this;
switch (_that) {
case _TrackingLocationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackingLocationModel value)?  $default,){
final _that = this;
switch (_that) {
case _TrackingLocationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackingLocationModel() when $default != null:
return $default(_that.latitude,_that.longitude,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _TrackingLocationModel():
return $default(_that.latitude,_that.longitude,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _TrackingLocationModel() when $default != null:
return $default(_that.latitude,_that.longitude,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackingLocationModel implements TrackingLocationModel {
  const _TrackingLocationModel({required this.latitude, required this.longitude, required this.timestamp});
  factory _TrackingLocationModel.fromJson(Map<String, dynamic> json) => _$TrackingLocationModelFromJson(json);

@override final  double latitude;
@override final  double longitude;
@override final  DateTime timestamp;

/// Create a copy of TrackingLocationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackingLocationModelCopyWith<_TrackingLocationModel> get copyWith => __$TrackingLocationModelCopyWithImpl<_TrackingLocationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackingLocationModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackingLocationModel&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,timestamp);

@override
String toString() {
  return 'TrackingLocationModel(latitude: $latitude, longitude: $longitude, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$TrackingLocationModelCopyWith<$Res> implements $TrackingLocationModelCopyWith<$Res> {
  factory _$TrackingLocationModelCopyWith(_TrackingLocationModel value, $Res Function(_TrackingLocationModel) _then) = __$TrackingLocationModelCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, DateTime timestamp
});




}
/// @nodoc
class __$TrackingLocationModelCopyWithImpl<$Res>
    implements _$TrackingLocationModelCopyWith<$Res> {
  __$TrackingLocationModelCopyWithImpl(this._self, this._then);

  final _TrackingLocationModel _self;
  final $Res Function(_TrackingLocationModel) _then;

/// Create a copy of TrackingLocationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? timestamp = null,}) {
  return _then(_TrackingLocationModel(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
