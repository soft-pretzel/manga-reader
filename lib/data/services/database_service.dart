import 'dart:io';

import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import '../../utils/result.dart';
import '../models/book/book.dart';
import '../models/folder.dart';
import '../models/opds_feed.dart';
import '../models/server/server.dart';

final uuid = Uuid();

class DatabaseService {
  static const _name = 'manga_reader.db';

  Future<void> deleteBook(String id) async {
    final db = await _database();
    await db.delete('books', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deleteFolder(String id) async {
    final db = await _database();
    await db.delete('folders', where: 'id = ?', whereArgs: [id]);
  }

  Future<String> generateId() async {
    return uuid.v7();
  }

  Future<List<Book?>> getAllBooks() async {
    final db = await _database();
    final mapList = await db.query('books');
    return [for (final map in mapList) Book.fromMap(map)];
  }

  Future<List<Folder?>> getAllFolders() async {
    final db = await _database();
    final mapList = await db.query('folders');
    return [for (final map in mapList) Folder.fromMap(map)];
  }

  Future<Book> getBook(String id) async {
    final db = await _database();
    final mapList = await db.query('books', where: 'id = ?', whereArgs: [id]);
    return Book.fromMap(mapList.single);
  }

  Future<Book?> getBookByPath(String path) async {
    final db = await _database();
    final book = await db.query('books', where: 'path = ?', whereArgs: [path]);
    return book.isNotEmpty ? Book.fromMap(book.single) : null;
  }

  Future<List<Book>> getBooksByParentId(String parentId) async {
    final db = await _database();
    final books = await db.query(
      'books',
      where: 'parent_id = ?',
      whereArgs: [parentId],
    );
    return books.map((book) => Book.fromMap(book)).toList();
  }

  Future<FileStat> getDatabaseInfo() async {
    final path = '${await getDatabasesPath()}${Platform.pathSeparator}$_name';
    return await File(path).stat();
  }

  Future<List<Book>> getInProgressBooks() async {
    final db = await _database();
    final books = await db.query(
      'books',
      where: 'reading_status = ?',
      whereArgs: [1],
      orderBy: 'last_read DESC',
    );
    return books.map((book) => Book.fromMap(book)).toList();
  }

  Future<Folder?> getFolderById(String id) async {
    final db = await _database();
    final folder = await db.query('folders', where: 'id = ?', whereArgs: [id]);
    return folder.singleOrNull != null ? Folder.fromMap(folder.single) : null;
  }

  Future<Folder?> getFolderByTitle(String title) async {
    final db = await _database();
    final mapList = await db.query(
      'folders',
      where: 'title = ?',
      whereArgs: [title],
    );
    if (mapList.isEmpty) {
      return null;
    } else {
      return Folder.fromMap(mapList.single);
    }
  }

  Future<Folder?> getFolderByPath(String path) async {
    final db = await _database();
    final folder = await db.query(
      'folders',
      where: 'path = ?',
      whereArgs: [path],
    );
    return folder.isNotEmpty ? Folder.fromMap(folder.single) : null;
  }

  Future<List<Folder>> getFoldersByParentId(String? parentId) async {
    final db = await _database();
    final folders = await db.query(
      'folders',
      where: parentId != null ? 'parent_id = ?' : 'parent_id IS NULL',
      whereArgs: parentId != null ? [parentId] : null,
    );
    return folders.map((folder) => Folder.fromMap(folder)).toList();
  }

  Future<OpdsFeed?> getServer(String id) async {
    final db = await _database();
    final server = await db.query('servers', where: 'id = ?', whereArgs: [id]);
    return server.singleOrNull != null ? OpdsFeed.fromMap(server.single) : null;
  }

  // Future<Result<List<Server>>> getServers() async {
  //   final db = await _database();
  //   try {
  //     final mapList = await db.query('servers');
  //     return Result.ok([for (final map in mapList) Server.fromJson(map)]);
  //   } on Exception catch (e) {
  //     return Result.error(e);
  //   }
  // }

  Future<void> insertBook(Book book) async {
    final db = await _database();
    await db.insert('books', book.toMap());
  }

  Future<void> insertFolder(Folder folder) async {
    final db = await _database();
    await db.insert('folders', folder.toMap());
  }

  // Future<Result<Server>> insertServer(Server server) async {
  //   final db = await _database();
  //   try {
  //     final id = await db.insert('servers', server.toJson());
  //     if (id != 0) {
  //       final server = await db.query(
  //         'servers',
  //         where: 'id = ?',
  //         whereArgs: [id],
  //       );
  //       return Result.ok(Server.fromJson(server.single));
  //     } else {
  //       return Result.error(Exception('Invalid server'));
  //     }
  //   } on Exception catch (e) {
  //     return Result.error(e);
  //   }
  // }

  Future<void> updateBook(Book book) async {
    final db = await _database();
    await db.update(
      'books',
      book.toMap(),
      where: 'id = ?',
      whereArgs: [book.id],
    );
  }

  Future<void> updateFolder(Folder folder) async {
    final db = await _database();
    await db.update(
      'folders',
      folder.toMap(),
      where: 'id = ?',
      whereArgs: [folder.id],
    );
  }

  Future<Database> _database() async {
    // await deleteDatabase('manga_reader.db');
    return openDatabase(
      _name,
      onCreate: (db, version) async {
        await db.execute('''
CREATE TABLE books (
id TEXT PRIMARY KEY,
aspect_ratio REAL,
author TEXT,
cover TEXT,
current_page INTEGER,
date_added INTEGER NOT NULL,
description TEXT,
format INTEGER,
genres TEXT,
goodreads TEXT,
isbn TEXT,
language TEXT,
last_modified INTEGER,
last_read INTEGER,
library_thing TEXT,
open_library TEXT,
page_count INTEGER,
parent_id TEXT NOT NULL,
path TEXT NOT NULL,
publish_year INTEGER,
publisher TEXT,
reading_status INTEGER,
series TEXT,
series_index REAL,
subtitle TEXT,
title TEXT,
FOREIGN KEY(parent_id) REFERENCES folders(id) ON DELETE CASCADE
) WITHOUT ROWID;
''');
        await db.execute('''
CREATE TABLE folders (
id TEXT PRIMARY KEY,
covers TEXT,
date_added INTEGER NOT NULL,
item_count INTEGER NOT NULL,
last_modified INTEGER,
parent_id TEXT,
path TEXT NOT NULL,
title TEXT,
FOREIGN KEY(parent_id) REFERENCES folders(id) ON DELETE CASCADE
) WITHOUT ROWID;
''');
        await db.execute('''
CREATE TABLE servers (
id TEXT PRIMARY KEY,
api_key TEXT NOT NULL,
date_added INTEGER NOT NULL,
name TEXT NOT NULL,
type INTEGER NOT NULL,
url TEXT NOT NULL
) WITHOUT ROWID;
''');
      },
      version: 1,
    );
  }
}
