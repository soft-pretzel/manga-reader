// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(book)
final bookProvider = BookFamily._();

final class BookProvider
    extends $FunctionalProvider<AsyncValue<Book>, Book, FutureOr<Book>>
    with $FutureModifier<Book>, $FutureProvider<Book> {
  BookProvider._({required BookFamily super.from, required int super.argument})
    : super(
        retry: null,
        name: r'bookProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bookHash();

  @override
  String toString() {
    return r'bookProvider'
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
    return book(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BookProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookHash() => r'21047d0ef13f5881d89bb1d41147b389bd73fb6f';

final class BookFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Book>, int> {
  BookFamily._()
    : super(
        retry: null,
        name: r'bookProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BookProvider call(int id) => BookProvider._(argument: id, from: this);

  @override
  String toString() => r'bookProvider';
}

@ProviderFor(MenuVisible)
final menuVisibleProvider = MenuVisibleProvider._();

final class MenuVisibleProvider extends $NotifierProvider<MenuVisible, bool> {
  MenuVisibleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'menuVisibleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$menuVisibleHash();

  @$internal
  @override
  MenuVisible create() => MenuVisible();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$menuVisibleHash() => r'66221fb1f2ea082212734b9261b7cdaaa63b902a';

abstract class _$MenuVisible extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(pages)
final pagesProvider = PagesFamily._();

final class PagesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Uint8List?>>,
          List<Uint8List?>,
          Stream<List<Uint8List?>>
        >
    with $FutureModifier<List<Uint8List?>>, $StreamProvider<List<Uint8List?>> {
  PagesProvider._({
    required PagesFamily super.from,
    required Book super.argument,
  }) : super(
         retry: null,
         name: r'pagesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$pagesHash();

  @override
  String toString() {
    return r'pagesProvider'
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
    return pages(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$pagesHash() => r'cf88cacbefea0346a32c8b513cb3d096ea507a6c';

final class PagesFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Uint8List?>>, Book> {
  PagesFamily._()
    : super(
        retry: null,
        name: r'pagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PagesProvider call(Book book) => PagesProvider._(argument: book, from: this);

  @override
  String toString() => r'pagesProvider';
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

@ProviderFor(Scrollable)
final scrollableProvider = ScrollableProvider._();

final class ScrollableProvider extends $NotifierProvider<Scrollable, bool> {
  ScrollableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scrollableProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scrollableHash();

  @$internal
  @override
  Scrollable create() => Scrollable();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$scrollableHash() => r'14d35501d7588366a1020b0c1f0c2bb17968c64e';

abstract class _$Scrollable extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
