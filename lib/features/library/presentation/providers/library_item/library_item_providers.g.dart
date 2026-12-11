// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_item_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(libraryItemRepository)
final libraryItemRepositoryProvider = LibraryItemRepositoryProvider._();

final class LibraryItemRepositoryProvider
    extends
        $FunctionalProvider<
          LibraryItemRepository,
          LibraryItemRepository,
          LibraryItemRepository
        >
    with $Provider<LibraryItemRepository> {
  LibraryItemRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryItemRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryItemRepositoryHash();

  @$internal
  @override
  $ProviderElement<LibraryItemRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LibraryItemRepository create(Ref ref) {
    return libraryItemRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LibraryItemRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LibraryItemRepository>(value),
    );
  }
}

String _$libraryItemRepositoryHash() =>
    r'16f891eec0bf3f6e4d9aab81f6d5788c152a8ff8';

@ProviderFor(watchLibraryItems)
final watchLibraryItemsProvider = WatchLibraryItemsFamily._();

final class WatchLibraryItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<LibraryItem>>,
          List<LibraryItem>,
          Stream<List<LibraryItem>>
        >
    with
        $FutureModifier<List<LibraryItem>>,
        $StreamProvider<List<LibraryItem>> {
  WatchLibraryItemsProvider._({
    required WatchLibraryItemsFamily super.from,
    required int? super.argument,
  }) : super(
         retry: null,
         name: r'watchLibraryItemsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$watchLibraryItemsHash();

  @override
  String toString() {
    return r'watchLibraryItemsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<LibraryItem>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<LibraryItem>> create(Ref ref) {
    final argument = this.argument as int?;
    return watchLibraryItems(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WatchLibraryItemsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$watchLibraryItemsHash() => r'bb4abd025e5bd5535cbcb508ff0b2c47e0ed174a';

final class WatchLibraryItemsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<LibraryItem>>, int?> {
  WatchLibraryItemsFamily._()
    : super(
        retry: null,
        name: r'watchLibraryItemsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WatchLibraryItemsProvider call(int? folderId) =>
      WatchLibraryItemsProvider._(argument: folderId, from: this);

  @override
  String toString() => r'watchLibraryItemsProvider';
}
