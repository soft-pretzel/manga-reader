// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_item_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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

String _$watchLibraryItemsHash() => r'6ae50b4a8bb7344faf4dbe4c9be3e5b54e537444';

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
