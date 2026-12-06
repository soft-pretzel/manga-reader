// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_item_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(watchAllLibraryItems)
final watchAllLibraryItemsProvider = WatchAllLibraryItemsProvider._();

final class WatchAllLibraryItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<LibraryItem>>,
          List<LibraryItem>,
          Stream<List<LibraryItem>>
        >
    with
        $FutureModifier<List<LibraryItem>>,
        $StreamProvider<List<LibraryItem>> {
  WatchAllLibraryItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchAllLibraryItemsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchAllLibraryItemsHash();

  @$internal
  @override
  $StreamProviderElement<List<LibraryItem>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<LibraryItem>> create(Ref ref) {
    return watchAllLibraryItems(ref);
  }
}

String _$watchAllLibraryItemsHash() =>
    r'6e75eaa41289189bba0e0a108d767b3bb4cf67ab';
