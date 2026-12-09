// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(bookDataSource)
final bookDataSourceProvider = BookDataSourceProvider._();

final class BookDataSourceProvider
    extends $FunctionalProvider<BookDataSource, BookDataSource, BookDataSource>
    with $Provider<BookDataSource> {
  BookDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bookDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bookDataSourceHash();

  @$internal
  @override
  $ProviderElement<BookDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BookDataSource create(Ref ref) {
    return bookDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BookDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BookDataSource>(value),
    );
  }
}

String _$bookDataSourceHash() => r'7c3a853656704374738bc61c5160fe8a8d896059';
