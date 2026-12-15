import 'dart:io';
import 'dart:isolate';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:saf_stream/saf_stream.dart';
import 'package:saf_util/saf_util.dart';
import 'package:unseal/unseal.dart' show BookSession;

import '../../shared/domain/entities/book.dart';

part 'local_storage_service.g.dart';

class LocalStorageService {
  Future<int> getBookPageCount(String path) async {
    final session = await getBookSession(path);
    final pageCount = session.book.files.images.length;
    session.dispose();
    return pageCount;
  }

  Future<BookSession> getBookSession(String path) async {
    return Platform.isAndroid
        ? BookSession.open(await SafStream().readFileBytes(path))
        : BookSession.openFile(path);
  }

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

  Future<String> saveBookCover(Book book) async {
    final token = RootIsolateToken.instance;
    return await Isolate.run(() async {
      BackgroundIsolateBinaryMessenger.ensureInitialized(token!);
      final cache = Directory(
        '${(await getApplicationCacheDirectory()).path}${Platform.pathSeparator}covers',
      );
      cache.createSync(recursive: true);
      final session = await getBookSession(book.path);
      final cover = session.book.metadata.cover!;
      session.dispose();
      final file = File(
        '${cache.path}${Platform.pathSeparator}${book.id}.${cover.fileExtension}',
      );
      return (await file.writeAsBytes(cover.bytes, flush: true)).path;
    });
  }
}

@riverpod
LocalStorageService localStorageService(Ref ref) {
  return LocalStorageService();
}
