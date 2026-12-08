// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_data_source.dart';

// ignore_for_file: type=lint
mixin _$ServerDataSourceMixin on DatabaseAccessor<Database> {
  $ServersTable get servers => attachedDatabase.servers;
  ServerDataSourceManager get managers => ServerDataSourceManager(this);
}

class ServerDataSourceManager {
  final _$ServerDataSourceMixin _db;
  ServerDataSourceManager(this._db);
  $$ServersTableTableManager get servers =>
      $$ServersTableTableManager(_db.attachedDatabase, _db.servers);
}
