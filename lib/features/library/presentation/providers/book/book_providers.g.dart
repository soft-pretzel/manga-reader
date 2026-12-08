// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(bookCover)
final bookCoverProvider = BookCoverFamily._();

final class BookCoverProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  BookCoverProvider._({
    required BookCoverFamily super.from,
    required Book super.argument,
  }) : super(
         retry: null,
         name: r'bookCoverProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookCoverHash();

  @override
  String toString() {
    return r'bookCoverProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    final argument = this.argument as Book;
    return bookCover(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BookCoverProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookCoverHash() => r'27b763f185c842eb9320461e599e76f04c6404b7';

final class BookCoverFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<String>, Book> {
  BookCoverFamily._()
    : super(
        retry: null,
        name: r'bookCoverProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BookCoverProvider call(Book book) =>
      BookCoverProvider._(argument: book, from: this);

  @override
  String toString() => r'bookCoverProvider';
}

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

@ProviderFor(bookRepository)
final bookRepositoryProvider = BookRepositoryProvider._();

final class BookRepositoryProvider
    extends $FunctionalProvider<BookRepository, BookRepository, BookRepository>
    with $Provider<BookRepository> {
  BookRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bookRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bookRepositoryHash();

  @$internal
  @override
  $ProviderElement<BookRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BookRepository create(Ref ref) {
    return bookRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BookRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BookRepository>(value),
    );
  }
}

String _$bookRepositoryHash() => r'78be0cc616b841b5044f4ea571968ad665164b11';
