import 'dart:io';
import 'dart:isolate';

import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:saf_stream/saf_stream.dart';
import 'package:saf_util/saf_util.dart';
import 'package:unseal/unseal.dart';

import '../../../../../core/database/database.dart';
import '../../models/folder/folder_model.dart';

class FolderDataSource {
  Future<List<String>> getFolderCovers(FolderModel folder) async {
    final token = RootIsolateToken.instance;
    return await Isolate.run(() async {
      BackgroundIsolateBinaryMessenger.ensureInitialized(token!);
      final cache = await getApplicationCacheDirectory();
      List<String> covers = [];
      // if (Platform.isAndroid) {
      final files = await SafUtil().list(folder.path);
      for (int i = 0; i < 3; i++) {
        final file = files[i];
        final session = await BookSession.open(
          await SafStream().readFileBytes(file.uri),
        );
        final cover = session.book.metadata.cover!;
        final destFile = File(
          '${cache.path}${Platform.pathSeparator}${file.name.split('.').first}($i)${cover.fileExtension}',
        );
        await destFile.writeAsBytes(cover.bytes, flush: true);
        covers.add(destFile.path);
      }
      // } else {
      //   session = await BookSession.openFile(folder.path);
      // }
      return covers;
    });
  }

  Future<FoldersCompanion> getFolderDetails(String path) async {
    DateTime lastModified;
    String name;
    if (Platform.isAndroid) {
      final stat = (await SafUtil().stat(path, true))!;
      lastModified = DateTime.fromMillisecondsSinceEpoch(stat.lastModified);
      name = stat.name;
    } else {
      final dir = Directory(path);
      lastModified = dir.statSync().modified;
      name = path.split(Platform.pathSeparator).last;
    }
    return FoldersCompanion(
      lastModified: Value(lastModified),
      name: Value(name),
      path: Value(path),
    );
  }

  Future<int> getFolderItemCount(String path) async {
    int itemCount;
    if (Platform.isAndroid) {
      itemCount = (await SafUtil().list(path)).length;
    } else {
      itemCount = Directory(path).listSync(followLinks: false).length;
    }
    return itemCount;
  }

  Future<String?> getFolderPath() async {
    if (Platform.isAndroid) {
      return (await SafUtil().pickDirectory())?.uri;
    } else {
      return (await FilePicker.pickDirectory())?.toString();
    }
  }
}
