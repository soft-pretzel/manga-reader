// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Server _$ServerFromJson(Map<String, dynamic> json) => _Server(
  id: json['id'] as String,
  apiKey: json['apiKey'] as String?,
  dateAdded: DateTime.parse(json['dateAdded'] as String),
  name: json['name'] as String,
  password: json['password'] as String?,
  serverType: $enumDecode(_$ServerTypeEnumMap, json['serverType']),
  url: json['url'] as String,
  username: json['username'] as String?,
);

Map<String, dynamic> _$ServerToJson(_Server instance) => <String, dynamic>{
  'id': instance.id,
  'apiKey': instance.apiKey,
  'dateAdded': instance.dateAdded.toIso8601String(),
  'name': instance.name,
  'password': instance.password,
  'serverType': _$ServerTypeEnumMap[instance.serverType]!,
  'url': instance.url,
  'username': instance.username,
};

const _$ServerTypeEnumMap = {
  ServerType.kavita: 'kavita',
  ServerType.opds: 'opds',
  ServerType.stump: 'stump',
};
