import '../book/book.dart';
import '../folder/folder.dart';
import '../server/server.dart';

abstract class LibraryItem {
  const LibraryItem();

  String? getCover() {
    switch (runtimeType) {
      case Book:
        return (this as Book).cover;
      case Folder:
        return (this as Folder).covers?.first;
      default:
        throw Exception('Invalid LibraryItem type');
    }
  }

  DateTime getDateAdded() {
    switch (runtimeType) {
      case Book:
        return (this as Book).dateAdded;
      case Folder:
        return (this as Folder).dateAdded;
      case Server:
        return (this as Server).dateAdded;
      default:
        throw Exception('Invalid LibraryItem type');
    }
  }

  String getName() {
    switch (runtimeType) {
      case Book:
        return (this as Book).title;
      case Folder:
        return (this as Folder).name;
      case Server:
        return (this as Server).name;
      default:
        throw Exception('Invalid LibraryItem type');
    }
  }
}
