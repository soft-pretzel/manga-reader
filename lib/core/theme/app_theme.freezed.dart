// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_theme.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppTheme {

 Color get color; bool get dynamicMode; ThemeMode get mode;
/// Create a copy of AppTheme
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppThemeCopyWith<AppTheme> get copyWith => _$AppThemeCopyWithImpl<AppTheme>(this as AppTheme, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppTheme;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppTheme&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.dynamicMode, _this.dynamicMode) || other.dynamicMode == _this.dynamicMode)&&(identical(other.mode, _this.mode) || other.mode == _this.mode));
}


@override
int get hashCode {
  final _this = this as AppTheme;
  return Object.hash(runtimeType,_this.color,_this.dynamicMode,_this.mode);
}

@override
String toString() {
  final _this = this as AppTheme;
  return 'AppTheme(color: ${_this.color}, dynamicMode: ${_this.dynamicMode}, mode: ${_this.mode})';
}


}

/// @nodoc
abstract mixin class $AppThemeCopyWith<$Res>  {
  factory $AppThemeCopyWith(AppTheme value, $Res Function(AppTheme) _then) = _$AppThemeCopyWithImpl;
@useResult
$Res call({
 Color color, bool dynamicMode, ThemeMode mode
});




}
/// @nodoc
class _$AppThemeCopyWithImpl<$Res>
    implements $AppThemeCopyWith<$Res> {
  _$AppThemeCopyWithImpl(this._self, this._then);

  final AppTheme _self;
  final $Res Function(AppTheme) _then;

/// Create a copy of AppTheme
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? color = null,Object? dynamicMode = null,Object? mode = null,}) {
  return _then(AppTheme(
color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Color,dynamicMode: null == dynamicMode ? _self.dynamicMode : dynamicMode // ignore: cast_nullable_to_non_nullable
as bool,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ThemeMode,
  ));
}

}


/// Adds pattern-matching-related methods to [AppTheme].
extension AppThemePatterns on AppTheme {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppTheme value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppTheme() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppTheme value)  $default,){
final _that = this;
switch (_that) {
case _AppTheme():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppTheme value)?  $default,){
final _that = this;
switch (_that) {
case _AppTheme() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Color color,  bool dynamicMode,  ThemeMode mode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppTheme() when $default != null:
return $default(_that.color,_that.dynamicMode,_that.mode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Color color,  bool dynamicMode,  ThemeMode mode)  $default,) {final _that = this;
switch (_that) {
case _AppTheme():
return $default(_that.color,_that.dynamicMode,_that.mode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Color color,  bool dynamicMode,  ThemeMode mode)?  $default,) {final _that = this;
switch (_that) {
case _AppTheme() when $default != null:
return $default(_that.color,_that.dynamicMode,_that.mode);case _:
  return null;

}
}

}

/// @nodoc


class _AppTheme implements AppTheme {
  const _AppTheme({this.color = const Color(0xff6750a4), this.dynamicMode = false, this.mode = ThemeMode.system});
  

@override@JsonKey() final  Color color;
@override@JsonKey() final  bool dynamicMode;
@override@JsonKey() final  ThemeMode mode;

/// Create a copy of AppTheme
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppThemeCopyWith<_AppTheme> get copyWith => __$AppThemeCopyWithImpl<_AppTheme>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppTheme&&(identical(other.color, color) || other.color == color)&&(identical(other.dynamicMode, dynamicMode) || other.dynamicMode == dynamicMode)&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,color,dynamicMode,mode);
}

@override
String toString() {
    return 'AppTheme(color: $color, dynamicMode: $dynamicMode, mode: $mode)';
}


}

/// @nodoc
abstract mixin class _$AppThemeCopyWith<$Res> implements $AppThemeCopyWith<$Res> {
  factory _$AppThemeCopyWith(_AppTheme value, $Res Function(_AppTheme) _then) = __$AppThemeCopyWithImpl;
@override @useResult
$Res call({
 Color color, bool dynamicMode, ThemeMode mode
});




}
/// @nodoc
class __$AppThemeCopyWithImpl<$Res>
    implements _$AppThemeCopyWith<$Res> {
  __$AppThemeCopyWithImpl(this._self, this._then);

  final _AppTheme _self;
  final $Res Function(_AppTheme) _then;

/// Create a copy of AppTheme
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? color = null,Object? dynamicMode = null,Object? mode = null,}) {
  return _then(_AppTheme(
color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Color,dynamicMode: null == dynamicMode ? _self.dynamicMode : dynamicMode // ignore: cast_nullable_to_non_nullable
as bool,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ThemeMode,
  ));
}


}

// dart format on
