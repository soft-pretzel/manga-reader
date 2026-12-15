// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getBook)
final getBookProvider = GetBookFamily._();

final class GetBookProvider
    extends $FunctionalProvider<AsyncValue<Book>, Book, FutureOr<Book>>
    with $FutureModifier<Book>, $FutureProvider<Book> {
  GetBookProvider._({
    required GetBookFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'getBookProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getBookHash();

  @override
  String toString() {
    return r'getBookProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Book> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Book> create(Ref ref) {
    final argument = this.argument as int;
    return getBook(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetBookProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getBookHash() => r'01e9d6a7115c366d0acc0206de0c0689d0f7ee0b';

final class GetBookFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Book>, int> {
  GetBookFamily._()
    : super(
        retry: null,
        name: r'getBookProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetBookProvider call(int id) => GetBookProvider._(argument: id, from: this);

  @override
  String toString() => r'getBookProvider';
}

@ProviderFor(getPages)
final getPagesProvider = GetPagesFamily._();

final class GetPagesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Uint8List?>>,
          List<Uint8List?>,
          Stream<List<Uint8List?>>
        >
    with $FutureModifier<List<Uint8List?>>, $StreamProvider<List<Uint8List?>> {
  GetPagesProvider._({
    required GetPagesFamily super.from,
    required Book super.argument,
  }) : super(
         retry: null,
         name: r'getPagesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getPagesHash();

  @override
  String toString() {
    return r'getPagesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Uint8List?>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Uint8List?>> create(Ref ref) {
    final argument = this.argument as Book;
    return getPages(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetPagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getPagesHash() => r'9b662033574bc84ac57205d32fa2e421e2245d7c';

final class GetPagesFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Uint8List?>>, Book> {
  GetPagesFamily._()
    : super(
        retry: null,
        name: r'getPagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetPagesProvider call(Book book) =>
      GetPagesProvider._(argument: book, from: this);

  @override
  String toString() => r'getPagesProvider';
}

@ProviderFor(setCurrentPage)
final setCurrentPageProvider = SetCurrentPageFamily._();

final class SetCurrentPageProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  SetCurrentPageProvider._({
    required SetCurrentPageFamily super.from,
    required (int, int) super.argument,
  }) : super(
         retry: null,
         name: r'setCurrentPageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$setCurrentPageHash();

  @override
  String toString() {
    return r'setCurrentPageProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as (int, int);
    return setCurrentPage(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is SetCurrentPageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$setCurrentPageHash() => r'e9f9a1318b71a45c3d1867ab1a610c8364e707b6';

final class SetCurrentPageFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<void>, (int, int)> {
  SetCurrentPageFamily._()
    : super(
        retry: null,
        name: r'setCurrentPageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SetCurrentPageProvider call(int id, int currentPage) =>
      SetCurrentPageProvider._(argument: (id, currentPage), from: this);

  @override
  String toString() => r'setCurrentPageProvider';
}

@ProviderFor(setReadingStatus)
final setReadingStatusProvider = SetReadingStatusFamily._();

final class SetReadingStatusProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  SetReadingStatusProvider._({
    required SetReadingStatusFamily super.from,
    required (int, ReadingStatus) super.argument,
  }) : super(
         retry: null,
         name: r'setReadingStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$setReadingStatusHash();

  @override
  String toString() {
    return r'setReadingStatusProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as (int, ReadingStatus);
    return setReadingStatus(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is SetReadingStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$setReadingStatusHash() => r'f7e5278b6c2a2d1cd7ac37658cf1efa34b2e374e';

final class SetReadingStatusFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<void>, (int, ReadingStatus)> {
  SetReadingStatusFamily._()
    : super(
        retry: null,
        name: r'setReadingStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SetReadingStatusProvider call(int id, ReadingStatus status) =>
      SetReadingStatusProvider._(argument: (id, status), from: this);

  @override
  String toString() => r'setReadingStatusProvider';
}
