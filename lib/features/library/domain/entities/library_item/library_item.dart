import '../book/book.dart';
import '../folder/folder.dart';
import '../server/server.dart';

abstract class LibraryItem {
  const LibraryItem();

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
