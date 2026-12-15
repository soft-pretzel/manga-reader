// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookModel {

 int get id; String? get cover; int get currentPage; DateTime get dateAdded; int get folderId; DateTime get lastModified; DateTime? get lastRead; int get pageCount; String get path; String get series; int get status; String get title;
/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookModelCopyWith<BookModel> get copyWith => _$BookModelCopyWithImpl<BookModel>(this as BookModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.dateAdded, _this.dateAdded) || other.dateAdded == _this.dateAdded)&&(identical(other.folderId, _this.folderId) || other.folderId == _this.folderId)&&(identical(other.lastModified, _this.lastModified) || other.lastModified == _this.lastModified)&&(identical(other.lastRead, _this.lastRead) || other.lastRead == _this.lastRead)&&(identical(other.pageCount, _this.pageCount) || other.pageCount == _this.pageCount)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.title, _this.title) || other.title == _this.title));
}


@override
int get hashCode {
  final _this = this as BookModel;
  return Object.hash(runtimeType,_this.id,_this.cover,_this.currentPage,_this.dateAdded,_this.folderId,_this.lastModified,_this.lastRead,_this.pageCount,_this.path,_this.series,_this.status,_this.title);
}

@override
String toString() {
  final _this = this as BookModel;
  return 'BookModel(id: ${_this.id}, cover: ${_this.cover}, currentPage: ${_this.currentPage}, dateAdded: ${_this.dateAdded}, folderId: ${_this.folderId}, lastModified: ${_this.lastModified}, lastRead: ${_this.lastRead}, pageCount: ${_this.pageCount}, path: ${_this.path}, series: ${_this.series}, status: ${_this.status}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $BookModelCopyWith<$Res>  {
  factory $BookModelCopyWith(BookModel value, $Res Function(BookModel) _then) = _$BookModelCopyWithImpl;
@useResult
$Res call({
 int id, String? cover, int currentPage, DateTime dateAdded, int folderId, DateTime lastModified, DateTime? lastRead, int pageCount, String path, String series, int status, String title
});




}
/// @nodoc
class _$BookModelCopyWithImpl<$Res>
    implements $BookModelCopyWith<$Res> {
  _$BookModelCopyWithImpl(this._self, this._then);

  final BookModel _self;
  final $Res Function(BookModel) _then;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? cover = freezed,Object? currentPage = null,Object? dateAdded = null,Object? folderId = null,Object? lastModified = null,Object? lastRead = freezed,Object? pageCount = null,Object? path = null,Object? series = null,Object? status = null,Object? title = null,}) {
  return _then(BookModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String?,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,dateAdded: null == dateAdded ? _self.dateAdded : dateAdded // ignore: cast_nullable_to_non_nullable
as DateTime,folderId: null == folderId ? _self.folderId : folderId // ignore: cast_nullable_to_non_nullable
as int,lastModified: null == lastModified ? _self.lastModified : lastModified // ignore: cast_nullable_to_non_nullable
as DateTime,lastRead: freezed == lastRead ? _self.lastRead : lastRead // ignore: cast_nullable_to_non_nullable
as DateTime?,pageCount: null == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BookModel].
extension BookModelPatterns on BookModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookModel value)  $default,){
final _that = this;
switch (_that) {
case _BookModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? cover,  int currentPage,  DateTime dateAdded,  int folderId,  DateTime lastModified,  DateTime? lastRead,  int pageCount,  String path,  String series,  int status,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookModel() when $default != null:
return $default(_that.id,_that.cover,_that.currentPage,_that.dateAdded,_that.folderId,_that.lastModified,_that.lastRead,_that.pageCount,_that.path,_that.series,_that.status,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? cover,  int currentPage,  DateTime dateAdded,  int folderId,  DateTime lastModified,  DateTime? lastRead,  int pageCount,  String path,  String series,  int status,  String title)  $default,) {final _that = this;
switch (_that) {
case _BookModel():
return $default(_that.id,_that.cover,_that.currentPage,_that.dateAdded,_that.folderId,_that.lastModified,_that.lastRead,_that.pageCount,_that.path,_that.series,_that.status,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? cover,  int currentPage,  DateTime dateAdded,  int folderId,  DateTime lastModified,  DateTime? lastRead,  int pageCount,  String path,  String series,  int status,  String title)?  $default,) {final _that = this;
switch (_that) {
case _BookModel() when $default != null:
return $default(_that.id,_that.cover,_that.currentPage,_that.dateAdded,_that.folderId,_that.lastModified,_that.lastRead,_that.pageCount,_that.path,_that.series,_that.status,_that.title);case _:
  return null;

}
}

}

/// @nodoc


class _BookModel extends BookModel {
  const _BookModel({required this.id, this.cover, required this.currentPage, required this.dateAdded, required this.folderId, required this.lastModified, this.lastRead, required this.pageCount, required this.path, required this.series, required this.status, required this.title}): super._();
  

@override final  int id;
@override final  String? cover;
@override final  int currentPage;
@override final  DateTime dateAdded;
@override final  int folderId;
@override final  DateTime lastModified;
@override final  DateTime? lastRead;
@override final  int pageCount;
@override final  String path;
@override final  String series;
@override final  int status;
@override final  String title;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookModelCopyWith<_BookModel> get copyWith => __$BookModelCopyWithImpl<_BookModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookModel&&(identical(other.id, id) || other.id == id)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.dateAdded, dateAdded) || other.dateAdded == dateAdded)&&(identical(other.folderId, folderId) || other.folderId == folderId)&&(identical(other.lastModified, lastModified) || other.lastModified == lastModified)&&(identical(other.lastRead, lastRead) || other.lastRead == lastRead)&&(identical(other.pageCount, pageCount) || other.pageCount == pageCount)&&(identical(other.path, path) || other.path == path)&&(identical(other.series, series) || other.series == series)&&(identical(other.status, status) || other.status == status)&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,cover,currentPage,dateAdded,folderId,lastModified,lastRead,pageCount,path,series,status,title);
}

@override
String toString() {
    return 'BookModel(id: $id, cover: $cover, currentPage: $currentPage, dateAdded: $dateAdded, folderId: $folderId, lastModified: $lastModified, lastRead: $lastRead, pageCount: $pageCount, path: $path, series: $series, status: $status, title: $title)';
}


}

/// @nodoc
abstract mixin class _$BookModelCopyWith<$Res> implements $BookModelCopyWith<$Res> {
  factory _$BookModelCopyWith(_BookModel value, $Res Function(_BookModel) _then) = __$BookModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String? cover, int currentPage, DateTime dateAdded, int folderId, DateTime lastModified, DateTime? lastRead, int pageCount, String path, String series, int status, String title
});




}
/// @nodoc
class __$BookModelCopyWithImpl<$Res>
    implements _$BookModelCopyWith<$Res> {
  __$BookModelCopyWithImpl(this._self, this._then);

  final _BookModel _self;
  final $Res Function(_BookModel) _then;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cover = freezed,Object? currentPage = null,Object? dateAdded = null,Object? folderId = null,Object? lastModified = null,Object? lastRead = freezed,Object? pageCount = null,Object? path = null,Object? series = null,Object? status = null,Object? title = null,}) {
  return _then(_BookModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String?,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,dateAdded: null == dateAdded ? _self.dateAdded : dateAdded // ignore: cast_nullable_to_non_nullable
as DateTime,folderId: null == folderId ? _self.folderId : folderId // ignore: cast_nullable_to_non_nullable
as int,lastModified: null == lastModified ? _self.lastModified : lastModified // ignore: cast_nullable_to_non_nullable
as DateTime,lastRead: freezed == lastRead ? _self.lastRead : lastRead // ignore: cast_nullable_to_non_nullable
as DateTime?,pageCount: null == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
