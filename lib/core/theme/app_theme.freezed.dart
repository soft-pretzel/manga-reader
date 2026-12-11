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

 Color get color; bool get dynamicColor; ThemeMode get mode; bool get oledDarkMode;
/// Create a copy of AppTheme
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppThemeCopyWith<AppTheme> get copyWith => _$AppThemeCopyWithImpl<AppTheme>(this as AppTheme, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppTheme;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppTheme&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.dynamicColor, _this.dynamicColor) || other.dynamicColor == _this.dynamicColor)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.oledDarkMode, _this.oledDarkMode) || other.oledDarkMode == _this.oledDarkMode));
}


@override
int get hashCode {
  final _this = this as AppTheme;
  return Object.hash(runtimeType,_this.color,_this.dynamicColor,_this.mode,_this.oledDarkMode);
}

@override
String toString() {
  final _this = this as AppTheme;
  return 'AppTheme(color: ${_this.color}, dynamicColor: ${_this.dynamicColor}, mode: ${_this.mode}, oledDarkMode: ${_this.oledDarkMode})';
}


}

/// @nodoc
abstract mixin class $AppThemeCopyWith<$Res>  {
  factory $AppThemeCopyWith(AppTheme value, $Res Function(AppTheme) _then) = _$AppThemeCopyWithImpl;
@useResult
$Res call({
 Color color, bool dynamicColor, ThemeMode mode, bool oledDarkMode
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
@pragma('vm:prefer-inline') @override $Res call({Object? color = null,Object? dynamicColor = null,Object? mode = null,Object? oledDarkMode = null,}) {
  return _then(AppTheme(
color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Color,dynamicColor: null == dynamicColor ? _self.dynamicColor : dynamicColor // ignore: cast_nullable_to_non_nullable
as bool,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ThemeMode,oledDarkMode: null == oledDarkMode ? _self.oledDarkMode : oledDarkMode // ignore: cast_nullable_to_non_nullable
as bool,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Color color,  bool dynamicColor,  ThemeMode mode,  bool oledDarkMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppTheme() when $default != null:
return $default(_that.color,_that.dynamicColor,_that.mode,_that.oledDarkMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Color color,  bool dynamicColor,  ThemeMode mode,  bool oledDarkMode)  $default,) {final _that = this;
switch (_that) {
case _AppTheme():
return $default(_that.color,_that.dynamicColor,_that.mode,_that.oledDarkMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Color color,  bool dynamicColor,  ThemeMode mode,  bool oledDarkMode)?  $default,) {final _that = this;
switch (_that) {
case _AppTheme() when $default != null:
return $default(_that.color,_that.dynamicColor,_that.mode,_that.oledDarkMode);case _:
  return null;

}
}

}

/// @nodoc


class _AppTheme implements AppTheme {
  const _AppTheme({required this.color, required this.dynamicColor, required this.mode, required this.oledDarkMode});
  

@override final  Color color;
@override final  bool dynamicColor;
@override final  ThemeMode mode;
@override final  bool oledDarkMode;

/// Create a copy of AppTheme
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppThemeCopyWith<_AppTheme> get copyWith => __$AppThemeCopyWithImpl<_AppTheme>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppTheme&&(identical(other.color, color) || other.color == color)&&(identical(other.dynamicColor, dynamicColor) || other.dynamicColor == dynamicColor)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.oledDarkMode, oledDarkMode) || other.oledDarkMode == oledDarkMode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,color,dynamicColor,mode,oledDarkMode);
}

@override
String toString() {
    return 'AppTheme(color: $color, dynamicColor: $dynamicColor, mode: $mode, oledDarkMode: $oledDarkMode)';
}


}

/// @nodoc
abstract mixin class _$AppThemeCopyWith<$Res> implements $AppThemeCopyWith<$Res> {
  factory _$AppThemeCopyWith(_AppTheme value, $Res Function(_AppTheme) _then) = __$AppThemeCopyWithImpl;
@override @useResult
$Res call({
 Color color, bool dynamicColor, ThemeMode mode, bool oledDarkMode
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
@override @pragma('vm:prefer-inline') $Res call({Object? color = null,Object? dynamicColor = null,Object? mode = null,Object? oledDarkMode = null,}) {
  return _then(_AppTheme(
color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Color,dynamicColor: null == dynamicColor ? _self.dynamicColor : dynamicColor // ignore: cast_nullable_to_non_nullable
as bool,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ThemeMode,oledDarkMode: null == oledDarkMode ? _self.oledDarkMode : oledDarkMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
