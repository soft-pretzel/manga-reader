import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:saf_util/saf_util.dart';

class LocalStorageService {
  Future<int> getDirectoryItemCount(String path) async {
    return Platform.isAndroid
        ? (await SafUtil().list(path)).length
        : (Directory(path).listSync(followLinks: false)).length;
  }

  Future<List<String>> getDirectoryItems(String path) async {
    return Platform.isAndroid
        ? (await SafUtil().list(path)).map((file) => file.uri).toList()
        : (Directory(path).listSync(followLinks: false))
              .map((file) => file.path)
              .toList();
  }

  Future<DateTime> getLastModified(String path) async {
    return Platform.isAndroid
        ? DateTime.fromMillisecondsSinceEpoch(
            (await SafUtil().stat(path, null))!.lastModified,
          )
        : FileSystemEntity.isDirectorySync(path)
        ? Directory(path).statSync().modified
        : File(path).statSync().modified;
  }

  Future<String> getName(String path) async {
    return Platform.isAndroid
        ? (await SafUtil().stat(path, null))!.name.split('.').first
        : Uri.parse(path).pathSegments.last;
  }

  Future<bool> isDir(String path) async {
    return Platform.isAndroid
        ? (await SafUtil().stat(path, null))!.isDir
        : FileSystemEntity.isDirectorySync(path);
  }

  Future<String?> pickDirectory() async {
    return Platform.isAndroid
        ? (await SafUtil().pickDirectory(
            persistablePermission: true,
            writePermission: true,
          ))?.uri
        : (await FilePicker.pickDirectory())?.toString();
  }
}
