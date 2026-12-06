import '../folder/folder.dart';
import '../server/server.dart';

abstract class LibraryItem {
  const LibraryItem();

  DateTime getDateAdded() {
    switch (runtimeType) {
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
      case Folder:
        return (this as Folder).name;
      case Server:
        return (this as Server).name;
      default:
        throw Exception('Invalid LibraryItem type');
    }
  }
}
