// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Book {

 int? get id; String? get cover; DateTime get dateAdded; int get folderId; DateTime? get lastModified; DateTime? get lastRead; List<String>? get pages; String get path; String? get series; ReadingStatus get status; String get title;
/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookCopyWith<Book> get copyWith => _$BookCopyWithImpl<Book>(this as Book, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Book;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Book&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.dateAdded, _this.dateAdded) || other.dateAdded == _this.dateAdded)&&(identical(other.folderId, _this.folderId) || other.folderId == _this.folderId)&&(identical(other.lastModified, _this.lastModified) || other.lastModified == _this.lastModified)&&(identical(other.lastRead, _this.lastRead) || other.lastRead == _this.lastRead)&&const DeepCollectionEquality().equals(other.pages, _this.pages)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.title, _this.title) || other.title == _this.title));
}


@override
int get hashCode {
  final _this = this as Book;
  return Object.hash(runtimeType,_this.id,_this.cover,_this.dateAdded,_this.folderId,_this.lastModified,_this.lastRead,const DeepCollectionEquality().hash(_this.pages),_this.path,_this.series,_this.status,_this.title);
}

@override
String toString() {
  final _this = this as Book;
  return 'Book(id: ${_this.id}, cover: ${_this.cover}, dateAdded: ${_this.dateAdded}, folderId: ${_this.folderId}, lastModified: ${_this.lastModified}, lastRead: ${_this.lastRead}, pages: ${_this.pages}, path: ${_this.path}, series: ${_this.series}, status: ${_this.status}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $BookCopyWith<$Res>  {
  factory $BookCopyWith(Book value, $Res Function(Book) _then) = _$BookCopyWithImpl;
@useResult
$Res call({
 int? id, String? cover, DateTime dateAdded, int folderId, DateTime? lastModified, DateTime? lastRead, List<String>? pages, String path, String? series, ReadingStatus status, String title
});




}
/// @nodoc
class _$BookCopyWithImpl<$Res>
    implements $BookCopyWith<$Res> {
  _$BookCopyWithImpl(this._self, this._then);

  final Book _self;
  final $Res Function(Book) _then;

/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? cover = freezed,Object? dateAdded = null,Object? folderId = null,Object? lastModified = freezed,Object? lastRead = freezed,Object? pages = freezed,Object? path = null,Object? series = freezed,Object? status = null,Object? title = null,}) {
  return _then(Book(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String?,dateAdded: null == dateAdded ? _self.dateAdded : dateAdded // ignore: cast_nullable_to_non_nullable
as DateTime,folderId: null == folderId ? _self.folderId : folderId // ignore: cast_nullable_to_non_nullable
as int,lastModified: freezed == lastModified ? _self.lastModified : lastModified // ignore: cast_nullable_to_non_nullable
as DateTime?,lastRead: freezed == lastRead ? _self.lastRead : lastRead // ignore: cast_nullable_to_non_nullable
as DateTime?,pages: freezed == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as List<String>?,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReadingStatus,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Book].
extension BookPatterns on Book {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Book value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Book() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Book value)  $default,){
final _that = this;
switch (_that) {
case _Book():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Book value)?  $default,){
final _that = this;
switch (_that) {
case _Book() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? cover,  DateTime dateAdded,  int folderId,  DateTime? lastModified,  DateTime? lastRead,  List<String>? pages,  String path,  String? series,  ReadingStatus status,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Book() when $default != null:
return $default(_that.id,_that.cover,_that.dateAdded,_that.folderId,_that.lastModified,_that.lastRead,_that.pages,_that.path,_that.series,_that.status,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? cover,  DateTime dateAdded,  int folderId,  DateTime? lastModified,  DateTime? lastRead,  List<String>? pages,  String path,  String? series,  ReadingStatus status,  String title)  $default,) {final _that = this;
switch (_that) {
case _Book():
return $default(_that.id,_that.cover,_that.dateAdded,_that.folderId,_that.lastModified,_that.lastRead,_that.pages,_that.path,_that.series,_that.status,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? cover,  DateTime dateAdded,  int folderId,  DateTime? lastModified,  DateTime? lastRead,  List<String>? pages,  String path,  String? series,  ReadingStatus status,  String title)?  $default,) {final _that = this;
switch (_that) {
case _Book() when $default != null:
return $default(_that.id,_that.cover,_that.dateAdded,_that.folderId,_that.lastModified,_that.lastRead,_that.pages,_that.path,_that.series,_that.status,_that.title);case _:
  return null;

}
}

}

/// @nodoc


class _Book extends Book {
  const _Book({this.id, this.cover, required this.dateAdded, required this.folderId, this.lastModified, this.lastRead,  List<String>? pages, required this.path, this.series, required this.status, required this.title}): _pages = pages,super._();
  

@override final  int? id;
@override final  String? cover;
@override final  DateTime dateAdded;
@override final  int folderId;
@override final  DateTime? lastModified;
@override final  DateTime? lastRead;
 final  List<String>? _pages;
@override List<String>? get pages {
  final value = _pages;
  if (value == null) return null;
  if (_pages is EqualUnmodifiableListView) return _pages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String path;
@override final  String? series;
@override final  ReadingStatus status;
@override final  String title;

/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookCopyWith<_Book> get copyWith => __$BookCopyWithImpl<_Book>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Book&&(identical(other.id, id) || other.id == id)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.dateAdded, dateAdded) || other.dateAdded == dateAdded)&&(identical(other.folderId, folderId) || other.folderId == folderId)&&(identical(other.lastModified, lastModified) || other.lastModified == lastModified)&&(identical(other.lastRead, lastRead) || other.lastRead == lastRead)&&const DeepCollectionEquality().equals(other.pages, _pages)&&(identical(other.path, path) || other.path == path)&&(identical(other.series, series) || other.series == series)&&(identical(other.status, status) || other.status == status)&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,cover,dateAdded,folderId,lastModified,lastRead,const DeepCollectionEquality().hash(_pages),path,series,status,title);
}

@override
String toString() {
    return 'Book(id: $id, cover: $cover, dateAdded: $dateAdded, folderId: $folderId, lastModified: $lastModified, lastRead: $lastRead, pages: $pages, path: $path, series: $series, status: $status, title: $title)';
}


}

/// @nodoc
abstract mixin class _$BookCopyWith<$Res> implements $BookCopyWith<$Res> {
  factory _$BookCopyWith(_Book value, $Res Function(_Book) _then) = __$BookCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? cover, DateTime dateAdded, int folderId, DateTime? lastModified, DateTime? lastRead, List<String>? pages, String path, String? series, ReadingStatus status, String title
});




}
/// @nodoc
class __$BookCopyWithImpl<$Res>
    implements _$BookCopyWith<$Res> {
  __$BookCopyWithImpl(this._self, this._then);

  final _Book _self;
  final $Res Function(_Book) _then;

/// Create a copy of Book
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? cover = freezed,Object? dateAdded = null,Object? folderId = null,Object? lastModified = freezed,Object? lastRead = freezed,Object? pages = freezed,Object? path = null,Object? series = freezed,Object? status = null,Object? title = null,}) {
  return _then(_Book(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String?,dateAdded: null == dateAdded ? _self.dateAdded : dateAdded // ignore: cast_nullable_to_non_nullable
as DateTime,folderId: null == folderId ? _self.folderId : folderId // ignore: cast_nullable_to_non_nullable
as int,lastModified: freezed == lastModified ? _self.lastModified : lastModified // ignore: cast_nullable_to_non_nullable
as DateTime?,lastRead: freezed == lastRead ? _self.lastRead : lastRead // ignore: cast_nullable_to_non_nullable
as DateTime?,pages: freezed == pages ? _self._pages : pages // ignore: cast_nullable_to_non_nullable
as List<String>?,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReadingStatus,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
