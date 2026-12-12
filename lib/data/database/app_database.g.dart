// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DeviceInfosTable extends DeviceInfos
    with TableInfo<$DeviceInfosTable, DeviceInfoEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeviceInfosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _deviceUuidMeta =
      const VerificationMeta('deviceUuid');
  @override
  late final GeneratedColumn<String> deviceUuid = GeneratedColumn<String>(
      'device_uuid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _platformMeta =
      const VerificationMeta('platform');
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
      'platform', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _appVersionMeta =
      const VerificationMeta('appVersion');
  @override
  late final GeneratedColumn<String> appVersion = GeneratedColumn<String>(
      'app_version', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _registeredAtMeta =
      const VerificationMeta('registeredAt');
  @override
  late final GeneratedColumn<DateTime> registeredAt = GeneratedColumn<DateTime>(
      'registered_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastApiCheckAtMeta =
      const VerificationMeta('lastApiCheckAt');
  @override
  late final GeneratedColumn<DateTime> lastApiCheckAt =
      GeneratedColumn<DateTime>('last_api_check_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastSuccessfulSyncAtMeta =
      const VerificationMeta('lastSuccessfulSyncAt');
  @override
  late final GeneratedColumn<DateTime> lastSuccessfulSyncAt =
      GeneratedColumn<DateTime>('last_successful_sync_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _serverRegistrationStatusMeta =
      const VerificationMeta('serverRegistrationStatus');
  @override
  late final GeneratedColumn<String> serverRegistrationStatus =
      GeneratedColumn<String>('server_registration_status', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('unregistered'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        deviceUuid,
        platform,
        appVersion,
        registeredAt,
        lastApiCheckAt,
        lastSuccessfulSyncAt,
        serverRegistrationStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'device_infos';
  @override
  VerificationContext validateIntegrity(Insertable<DeviceInfoEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('device_uuid')) {
      context.handle(
          _deviceUuidMeta,
          deviceUuid.isAcceptableOrUnknown(
              data['device_uuid']!, _deviceUuidMeta));
    } else if (isInserting) {
      context.missing(_deviceUuidMeta);
    }
    if (data.containsKey('platform')) {
      context.handle(_platformMeta,
          platform.isAcceptableOrUnknown(data['platform']!, _platformMeta));
    } else if (isInserting) {
      context.missing(_platformMeta);
    }
    if (data.containsKey('app_version')) {
      context.handle(
          _appVersionMeta,
          appVersion.isAcceptableOrUnknown(
              data['app_version']!, _appVersionMeta));
    } else if (isInserting) {
      context.missing(_appVersionMeta);
    }
    if (data.containsKey('registered_at')) {
      context.handle(
          _registeredAtMeta,
          registeredAt.isAcceptableOrUnknown(
              data['registered_at']!, _registeredAtMeta));
    }
    if (data.containsKey('last_api_check_at')) {
      context.handle(
          _lastApiCheckAtMeta,
          lastApiCheckAt.isAcceptableOrUnknown(
              data['last_api_check_at']!, _lastApiCheckAtMeta));
    }
    if (data.containsKey('last_successful_sync_at')) {
      context.handle(
          _lastSuccessfulSyncAtMeta,
          lastSuccessfulSyncAt.isAcceptableOrUnknown(
              data['last_successful_sync_at']!, _lastSuccessfulSyncAtMeta));
    }
    if (data.containsKey('server_registration_status')) {
      context.handle(
          _serverRegistrationStatusMeta,
          serverRegistrationStatus.isAcceptableOrUnknown(
              data['server_registration_status']!,
              _serverRegistrationStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeviceInfoEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeviceInfoEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      deviceUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_uuid'])!,
      platform: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}platform'])!,
      appVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}app_version'])!,
      registeredAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}registered_at']),
      lastApiCheckAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_api_check_at']),
      lastSuccessfulSyncAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}last_successful_sync_at']),
      serverRegistrationStatus: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}server_registration_status'])!,
    );
  }

  @override
  $DeviceInfosTable createAlias(String alias) {
    return $DeviceInfosTable(attachedDatabase, alias);
  }
}

class DeviceInfoEntity extends DataClass
    implements Insertable<DeviceInfoEntity> {
  final int id;
  final String deviceUuid;
  final String platform;
  final String appVersion;
  final DateTime? registeredAt;
  final DateTime? lastApiCheckAt;
  final DateTime? lastSuccessfulSyncAt;
  final String serverRegistrationStatus;
  const DeviceInfoEntity(
      {required this.id,
      required this.deviceUuid,
      required this.platform,
      required this.appVersion,
      this.registeredAt,
      this.lastApiCheckAt,
      this.lastSuccessfulSyncAt,
      required this.serverRegistrationStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['device_uuid'] = Variable<String>(deviceUuid);
    map['platform'] = Variable<String>(platform);
    map['app_version'] = Variable<String>(appVersion);
    if (!nullToAbsent || registeredAt != null) {
      map['registered_at'] = Variable<DateTime>(registeredAt);
    }
    if (!nullToAbsent || lastApiCheckAt != null) {
      map['last_api_check_at'] = Variable<DateTime>(lastApiCheckAt);
    }
    if (!nullToAbsent || lastSuccessfulSyncAt != null) {
      map['last_successful_sync_at'] = Variable<DateTime>(lastSuccessfulSyncAt);
    }
    map['server_registration_status'] =
        Variable<String>(serverRegistrationStatus);
    return map;
  }

  DeviceInfosCompanion toCompanion(bool nullToAbsent) {
    return DeviceInfosCompanion(
      id: Value(id),
      deviceUuid: Value(deviceUuid),
      platform: Value(platform),
      appVersion: Value(appVersion),
      registeredAt: registeredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(registeredAt),
      lastApiCheckAt: lastApiCheckAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastApiCheckAt),
      lastSuccessfulSyncAt: lastSuccessfulSyncAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSuccessfulSyncAt),
      serverRegistrationStatus: Value(serverRegistrationStatus),
    );
  }

  factory DeviceInfoEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeviceInfoEntity(
      id: serializer.fromJson<int>(json['id']),
      deviceUuid: serializer.fromJson<String>(json['deviceUuid']),
      platform: serializer.fromJson<String>(json['platform']),
      appVersion: serializer.fromJson<String>(json['appVersion']),
      registeredAt: serializer.fromJson<DateTime?>(json['registeredAt']),
      lastApiCheckAt: serializer.fromJson<DateTime?>(json['lastApiCheckAt']),
      lastSuccessfulSyncAt:
          serializer.fromJson<DateTime?>(json['lastSuccessfulSyncAt']),
      serverRegistrationStatus:
          serializer.fromJson<String>(json['serverRegistrationStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'deviceUuid': serializer.toJson<String>(deviceUuid),
      'platform': serializer.toJson<String>(platform),
      'appVersion': serializer.toJson<String>(appVersion),
      'registeredAt': serializer.toJson<DateTime?>(registeredAt),
      'lastApiCheckAt': serializer.toJson<DateTime?>(lastApiCheckAt),
      'lastSuccessfulSyncAt':
          serializer.toJson<DateTime?>(lastSuccessfulSyncAt),
      'serverRegistrationStatus':
          serializer.toJson<String>(serverRegistrationStatus),
    };
  }

  DeviceInfoEntity copyWith(
          {int? id,
          String? deviceUuid,
          String? platform,
          String? appVersion,
          Value<DateTime?> registeredAt = const Value.absent(),
          Value<DateTime?> lastApiCheckAt = const Value.absent(),
          Value<DateTime?> lastSuccessfulSyncAt = const Value.absent(),
          String? serverRegistrationStatus}) =>
      DeviceInfoEntity(
        id: id ?? this.id,
        deviceUuid: deviceUuid ?? this.deviceUuid,
        platform: platform ?? this.platform,
        appVersion: appVersion ?? this.appVersion,
        registeredAt:
            registeredAt.present ? registeredAt.value : this.registeredAt,
        lastApiCheckAt:
            lastApiCheckAt.present ? lastApiCheckAt.value : this.lastApiCheckAt,
        lastSuccessfulSyncAt: lastSuccessfulSyncAt.present
            ? lastSuccessfulSyncAt.value
            : this.lastSuccessfulSyncAt,
        serverRegistrationStatus:
            serverRegistrationStatus ?? this.serverRegistrationStatus,
      );
  DeviceInfoEntity copyWithCompanion(DeviceInfosCompanion data) {
    return DeviceInfoEntity(
      id: data.id.present ? data.id.value : this.id,
      deviceUuid:
          data.deviceUuid.present ? data.deviceUuid.value : this.deviceUuid,
      platform: data.platform.present ? data.platform.value : this.platform,
      appVersion:
          data.appVersion.present ? data.appVersion.value : this.appVersion,
      registeredAt: data.registeredAt.present
          ? data.registeredAt.value
          : this.registeredAt,
      lastApiCheckAt: data.lastApiCheckAt.present
          ? data.lastApiCheckAt.value
          : this.lastApiCheckAt,
      lastSuccessfulSyncAt: data.lastSuccessfulSyncAt.present
          ? data.lastSuccessfulSyncAt.value
          : this.lastSuccessfulSyncAt,
      serverRegistrationStatus: data.serverRegistrationStatus.present
          ? data.serverRegistrationStatus.value
          : this.serverRegistrationStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeviceInfoEntity(')
          ..write('id: $id, ')
          ..write('deviceUuid: $deviceUuid, ')
          ..write('platform: $platform, ')
          ..write('appVersion: $appVersion, ')
          ..write('registeredAt: $registeredAt, ')
          ..write('lastApiCheckAt: $lastApiCheckAt, ')
          ..write('lastSuccessfulSyncAt: $lastSuccessfulSyncAt, ')
          ..write('serverRegistrationStatus: $serverRegistrationStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      deviceUuid,
      platform,
      appVersion,
      registeredAt,
      lastApiCheckAt,
      lastSuccessfulSyncAt,
      serverRegistrationStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeviceInfoEntity &&
          other.id == this.id &&
          other.deviceUuid == this.deviceUuid &&
          other.platform == this.platform &&
          other.appVersion == this.appVersion &&
          other.registeredAt == this.registeredAt &&
          other.lastApiCheckAt == this.lastApiCheckAt &&
          other.lastSuccessfulSyncAt == this.lastSuccessfulSyncAt &&
          other.serverRegistrationStatus == this.serverRegistrationStatus);
}

class DeviceInfosCompanion extends UpdateCompanion<DeviceInfoEntity> {
  final Value<int> id;
  final Value<String> deviceUuid;
  final Value<String> platform;
  final Value<String> appVersion;
  final Value<DateTime?> registeredAt;
  final Value<DateTime?> lastApiCheckAt;
  final Value<DateTime?> lastSuccessfulSyncAt;
  final Value<String> serverRegistrationStatus;
  const DeviceInfosCompanion({
    this.id = const Value.absent(),
    this.deviceUuid = const Value.absent(),
    this.platform = const Value.absent(),
    this.appVersion = const Value.absent(),
    this.registeredAt = const Value.absent(),
    this.lastApiCheckAt = const Value.absent(),
    this.lastSuccessfulSyncAt = const Value.absent(),
    this.serverRegistrationStatus = const Value.absent(),
  });
  DeviceInfosCompanion.insert({
    this.id = const Value.absent(),
    required String deviceUuid,
    required String platform,
    required String appVersion,
    this.registeredAt = const Value.absent(),
    this.lastApiCheckAt = const Value.absent(),
    this.lastSuccessfulSyncAt = const Value.absent(),
    this.serverRegistrationStatus = const Value.absent(),
  })  : deviceUuid = Value(deviceUuid),
        platform = Value(platform),
        appVersion = Value(appVersion);
  static Insertable<DeviceInfoEntity> custom({
    Expression<int>? id,
    Expression<String>? deviceUuid,
    Expression<String>? platform,
    Expression<String>? appVersion,
    Expression<DateTime>? registeredAt,
    Expression<DateTime>? lastApiCheckAt,
    Expression<DateTime>? lastSuccessfulSyncAt,
    Expression<String>? serverRegistrationStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceUuid != null) 'device_uuid': deviceUuid,
      if (platform != null) 'platform': platform,
      if (appVersion != null) 'app_version': appVersion,
      if (registeredAt != null) 'registered_at': registeredAt,
      if (lastApiCheckAt != null) 'last_api_check_at': lastApiCheckAt,
      if (lastSuccessfulSyncAt != null)
        'last_successful_sync_at': lastSuccessfulSyncAt,
      if (serverRegistrationStatus != null)
        'server_registration_status': serverRegistrationStatus,
    });
  }

  DeviceInfosCompanion copyWith(
      {Value<int>? id,
      Value<String>? deviceUuid,
      Value<String>? platform,
      Value<String>? appVersion,
      Value<DateTime?>? registeredAt,
      Value<DateTime?>? lastApiCheckAt,
      Value<DateTime?>? lastSuccessfulSyncAt,
      Value<String>? serverRegistrationStatus}) {
    return DeviceInfosCompanion(
      id: id ?? this.id,
      deviceUuid: deviceUuid ?? this.deviceUuid,
      platform: platform ?? this.platform,
      appVersion: appVersion ?? this.appVersion,
      registeredAt: registeredAt ?? this.registeredAt,
      lastApiCheckAt: lastApiCheckAt ?? this.lastApiCheckAt,
      lastSuccessfulSyncAt: lastSuccessfulSyncAt ?? this.lastSuccessfulSyncAt,
      serverRegistrationStatus:
          serverRegistrationStatus ?? this.serverRegistrationStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (deviceUuid.present) {
      map['device_uuid'] = Variable<String>(deviceUuid.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (appVersion.present) {
      map['app_version'] = Variable<String>(appVersion.value);
    }
    if (registeredAt.present) {
      map['registered_at'] = Variable<DateTime>(registeredAt.value);
    }
    if (lastApiCheckAt.present) {
      map['last_api_check_at'] = Variable<DateTime>(lastApiCheckAt.value);
    }
    if (lastSuccessfulSyncAt.present) {
      map['last_successful_sync_at'] =
          Variable<DateTime>(lastSuccessfulSyncAt.value);
    }
    if (serverRegistrationStatus.present) {
      map['server_registration_status'] =
          Variable<String>(serverRegistrationStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeviceInfosCompanion(')
          ..write('id: $id, ')
          ..write('deviceUuid: $deviceUuid, ')
          ..write('platform: $platform, ')
          ..write('appVersion: $appVersion, ')
          ..write('registeredAt: $registeredAt, ')
          ..write('lastApiCheckAt: $lastApiCheckAt, ')
          ..write('lastSuccessfulSyncAt: $lastSuccessfulSyncAt, ')
          ..write('serverRegistrationStatus: $serverRegistrationStatus')
          ..write(')'))
        .toString();
  }
}

class $FilesTable extends Files with TableInfo<$FilesTable, FileEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _deviceUuidMeta =
      const VerificationMeta('deviceUuid');
  @override
  late final GeneratedColumn<String> deviceUuid = GeneratedColumn<String>(
      'device_uuid', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceKeyMeta =
      const VerificationMeta('sourceKey');
  @override
  late final GeneratedColumn<String> sourceKey = GeneratedColumn<String>(
      'source_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceGroupMeta =
      const VerificationMeta('sourceGroup');
  @override
  late final GeneratedColumn<String> sourceGroup = GeneratedColumn<String>(
      'source_group', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fileNameMeta =
      const VerificationMeta('fileName');
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
      'file_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _extensionMeta =
      const VerificationMeta('extension');
  @override
  late final GeneratedColumn<String> extension = GeneratedColumn<String>(
      'extension', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sizeBytesMeta =
      const VerificationMeta('sizeBytes');
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
      'size_bytes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contentUriMeta =
      const VerificationMeta('contentUri');
  @override
  late final GeneratedColumn<String> contentUri = GeneratedColumn<String>(
      'content_uri', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _accessiblePathMeta =
      const VerificationMeta('accessiblePath');
  @override
  late final GeneratedColumn<String> accessiblePath = GeneratedColumn<String>(
      'accessible_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _modifiedAtMeta =
      const VerificationMeta('modifiedAt');
  @override
  late final GeneratedColumn<DateTime> modifiedAt = GeneratedColumn<DateTime>(
      'modified_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _indexedAtMeta =
      const VerificationMeta('indexedAt');
  @override
  late final GeneratedColumn<DateTime> indexedAt = GeneratedColumn<DateTime>(
      'indexed_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _accessSourceMeta =
      const VerificationMeta('accessSource');
  @override
  late final GeneratedColumn<String> accessSource = GeneratedColumn<String>(
      'access_source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isAvailableMeta =
      const VerificationMeta('isAvailable');
  @override
  late final GeneratedColumn<bool> isAvailable = GeneratedColumn<bool>(
      'is_available', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_available" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _isDeletedMeta =
      const VerificationMeta('isDeleted');
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
      'is_deleted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_deleted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _contentFingerprintMeta =
      const VerificationMeta('contentFingerprint');
  @override
  late final GeneratedColumn<String> contentFingerprint =
      GeneratedColumn<String>('content_fingerprint', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        deviceUuid,
        sourceKey,
        sourceGroup,
        fileName,
        extension,
        sizeBytes,
        category,
        contentUri,
        accessiblePath,
        modifiedAt,
        indexedAt,
        updatedAt,
        accessSource,
        isAvailable,
        isDeleted,
        syncStatus,
        contentFingerprint
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'files';
  @override
  VerificationContext validateIntegrity(Insertable<FileEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('device_uuid')) {
      context.handle(
          _deviceUuidMeta,
          deviceUuid.isAcceptableOrUnknown(
              data['device_uuid']!, _deviceUuidMeta));
    } else if (isInserting) {
      context.missing(_deviceUuidMeta);
    }
    if (data.containsKey('source_key')) {
      context.handle(_sourceKeyMeta,
          sourceKey.isAcceptableOrUnknown(data['source_key']!, _sourceKeyMeta));
    } else if (isInserting) {
      context.missing(_sourceKeyMeta);
    }
    if (data.containsKey('source_group')) {
      context.handle(
          _sourceGroupMeta,
          sourceGroup.isAcceptableOrUnknown(
              data['source_group']!, _sourceGroupMeta));
    } else if (isInserting) {
      context.missing(_sourceGroupMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(_fileNameMeta,
          fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta));
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('extension')) {
      context.handle(_extensionMeta,
          extension.isAcceptableOrUnknown(data['extension']!, _extensionMeta));
    } else if (isInserting) {
      context.missing(_extensionMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(_sizeBytesMeta,
          sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta));
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('content_uri')) {
      context.handle(
          _contentUriMeta,
          contentUri.isAcceptableOrUnknown(
              data['content_uri']!, _contentUriMeta));
    } else if (isInserting) {
      context.missing(_contentUriMeta);
    }
    if (data.containsKey('accessible_path')) {
      context.handle(
          _accessiblePathMeta,
          accessiblePath.isAcceptableOrUnknown(
              data['accessible_path']!, _accessiblePathMeta));
    }
    if (data.containsKey('modified_at')) {
      context.handle(
          _modifiedAtMeta,
          modifiedAt.isAcceptableOrUnknown(
              data['modified_at']!, _modifiedAtMeta));
    } else if (isInserting) {
      context.missing(_modifiedAtMeta);
    }
    if (data.containsKey('indexed_at')) {
      context.handle(_indexedAtMeta,
          indexedAt.isAcceptableOrUnknown(data['indexed_at']!, _indexedAtMeta));
    } else if (isInserting) {
      context.missing(_indexedAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('access_source')) {
      context.handle(
          _accessSourceMeta,
          accessSource.isAcceptableOrUnknown(
              data['access_source']!, _accessSourceMeta));
    } else if (isInserting) {
      context.missing(_accessSourceMeta);
    }
    if (data.containsKey('is_available')) {
      context.handle(
          _isAvailableMeta,
          isAvailable.isAcceptableOrUnknown(
              data['is_available']!, _isAvailableMeta));
    }
    if (data.containsKey('is_deleted')) {
      context.handle(_isDeletedMeta,
          isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('content_fingerprint')) {
      context.handle(
          _contentFingerprintMeta,
          contentFingerprint.isAcceptableOrUnknown(
              data['content_fingerprint']!, _contentFingerprintMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {deviceUuid, sourceKey},
      ];
  @override
  FileEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FileEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      deviceUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_uuid'])!,
      sourceKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_key'])!,
      sourceGroup: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_group'])!,
      fileName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_name'])!,
      extension: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}extension'])!,
      sizeBytes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}size_bytes'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      contentUri: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content_uri'])!,
      accessiblePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}accessible_path']),
      modifiedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}modified_at'])!,
      indexedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}indexed_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      accessSource: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}access_source'])!,
      isAvailable: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_available'])!,
      isDeleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_deleted'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      contentFingerprint: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}content_fingerprint']),
    );
  }

  @override
  $FilesTable createAlias(String alias) {
    return $FilesTable(attachedDatabase, alias);
  }
}

class FileEntity extends DataClass implements Insertable<FileEntity> {
  /// Stable ID: UUIDv5(deviceUuid | sourceKey). Never derived from the path.
  final String id;
  final String deviceUuid;
  final String sourceKey;
  final String sourceGroup;
  final String fileName;
  final String extension;
  final int sizeBytes;
  final String category;
  final String contentUri;
  final String? accessiblePath;
  final DateTime modifiedAt;
  final DateTime indexedAt;
  final DateTime updatedAt;
  final String accessSource;
  final bool isAvailable;
  final bool isDeleted;
  final String syncStatus;

  /// Cheap metadata fingerprint (size:modified:name). NOT a content hash.
  final String? contentFingerprint;
  const FileEntity(
      {required this.id,
      required this.deviceUuid,
      required this.sourceKey,
      required this.sourceGroup,
      required this.fileName,
      required this.extension,
      required this.sizeBytes,
      required this.category,
      required this.contentUri,
      this.accessiblePath,
      required this.modifiedAt,
      required this.indexedAt,
      required this.updatedAt,
      required this.accessSource,
      required this.isAvailable,
      required this.isDeleted,
      required this.syncStatus,
      this.contentFingerprint});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['device_uuid'] = Variable<String>(deviceUuid);
    map['source_key'] = Variable<String>(sourceKey);
    map['source_group'] = Variable<String>(sourceGroup);
    map['file_name'] = Variable<String>(fileName);
    map['extension'] = Variable<String>(extension);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['category'] = Variable<String>(category);
    map['content_uri'] = Variable<String>(contentUri);
    if (!nullToAbsent || accessiblePath != null) {
      map['accessible_path'] = Variable<String>(accessiblePath);
    }
    map['modified_at'] = Variable<DateTime>(modifiedAt);
    map['indexed_at'] = Variable<DateTime>(indexedAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['access_source'] = Variable<String>(accessSource);
    map['is_available'] = Variable<bool>(isAvailable);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || contentFingerprint != null) {
      map['content_fingerprint'] = Variable<String>(contentFingerprint);
    }
    return map;
  }

  FilesCompanion toCompanion(bool nullToAbsent) {
    return FilesCompanion(
      id: Value(id),
      deviceUuid: Value(deviceUuid),
      sourceKey: Value(sourceKey),
      sourceGroup: Value(sourceGroup),
      fileName: Value(fileName),
      extension: Value(extension),
      sizeBytes: Value(sizeBytes),
      category: Value(category),
      contentUri: Value(contentUri),
      accessiblePath: accessiblePath == null && nullToAbsent
          ? const Value.absent()
          : Value(accessiblePath),
      modifiedAt: Value(modifiedAt),
      indexedAt: Value(indexedAt),
      updatedAt: Value(updatedAt),
      accessSource: Value(accessSource),
      isAvailable: Value(isAvailable),
      isDeleted: Value(isDeleted),
      syncStatus: Value(syncStatus),
      contentFingerprint: contentFingerprint == null && nullToAbsent
          ? const Value.absent()
          : Value(contentFingerprint),
    );
  }

  factory FileEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FileEntity(
      id: serializer.fromJson<String>(json['id']),
      deviceUuid: serializer.fromJson<String>(json['deviceUuid']),
      sourceKey: serializer.fromJson<String>(json['sourceKey']),
      sourceGroup: serializer.fromJson<String>(json['sourceGroup']),
      fileName: serializer.fromJson<String>(json['fileName']),
      extension: serializer.fromJson<String>(json['extension']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      category: serializer.fromJson<String>(json['category']),
      contentUri: serializer.fromJson<String>(json['contentUri']),
      accessiblePath: serializer.fromJson<String?>(json['accessiblePath']),
      modifiedAt: serializer.fromJson<DateTime>(json['modifiedAt']),
      indexedAt: serializer.fromJson<DateTime>(json['indexedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      accessSource: serializer.fromJson<String>(json['accessSource']),
      isAvailable: serializer.fromJson<bool>(json['isAvailable']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      contentFingerprint:
          serializer.fromJson<String?>(json['contentFingerprint']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deviceUuid': serializer.toJson<String>(deviceUuid),
      'sourceKey': serializer.toJson<String>(sourceKey),
      'sourceGroup': serializer.toJson<String>(sourceGroup),
      'fileName': serializer.toJson<String>(fileName),
      'extension': serializer.toJson<String>(extension),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'category': serializer.toJson<String>(category),
      'contentUri': serializer.toJson<String>(contentUri),
      'accessiblePath': serializer.toJson<String?>(accessiblePath),
      'modifiedAt': serializer.toJson<DateTime>(modifiedAt),
      'indexedAt': serializer.toJson<DateTime>(indexedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'accessSource': serializer.toJson<String>(accessSource),
      'isAvailable': serializer.toJson<bool>(isAvailable),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'contentFingerprint': serializer.toJson<String?>(contentFingerprint),
    };
  }

  FileEntity copyWith(
          {String? id,
          String? deviceUuid,
          String? sourceKey,
          String? sourceGroup,
          String? fileName,
          String? extension,
          int? sizeBytes,
          String? category,
          String? contentUri,
          Value<String?> accessiblePath = const Value.absent(),
          DateTime? modifiedAt,
          DateTime? indexedAt,
          DateTime? updatedAt,
          String? accessSource,
          bool? isAvailable,
          bool? isDeleted,
          String? syncStatus,
          Value<String?> contentFingerprint = const Value.absent()}) =>
      FileEntity(
        id: id ?? this.id,
        deviceUuid: deviceUuid ?? this.deviceUuid,
        sourceKey: sourceKey ?? this.sourceKey,
        sourceGroup: sourceGroup ?? this.sourceGroup,
        fileName: fileName ?? this.fileName,
        extension: extension ?? this.extension,
        sizeBytes: sizeBytes ?? this.sizeBytes,
        category: category ?? this.category,
        contentUri: contentUri ?? this.contentUri,
        accessiblePath:
            accessiblePath.present ? accessiblePath.value : this.accessiblePath,
        modifiedAt: modifiedAt ?? this.modifiedAt,
        indexedAt: indexedAt ?? this.indexedAt,
        updatedAt: updatedAt ?? this.updatedAt,
        accessSource: accessSource ?? this.accessSource,
        isAvailable: isAvailable ?? this.isAvailable,
        isDeleted: isDeleted ?? this.isDeleted,
        syncStatus: syncStatus ?? this.syncStatus,
        contentFingerprint: contentFingerprint.present
            ? contentFingerprint.value
            : this.contentFingerprint,
      );
  FileEntity copyWithCompanion(FilesCompanion data) {
    return FileEntity(
      id: data.id.present ? data.id.value : this.id,
      deviceUuid:
          data.deviceUuid.present ? data.deviceUuid.value : this.deviceUuid,
      sourceKey: data.sourceKey.present ? data.sourceKey.value : this.sourceKey,
      sourceGroup:
          data.sourceGroup.present ? data.sourceGroup.value : this.sourceGroup,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      extension: data.extension.present ? data.extension.value : this.extension,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      category: data.category.present ? data.category.value : this.category,
      contentUri:
          data.contentUri.present ? data.contentUri.value : this.contentUri,
      accessiblePath: data.accessiblePath.present
          ? data.accessiblePath.value
          : this.accessiblePath,
      modifiedAt:
          data.modifiedAt.present ? data.modifiedAt.value : this.modifiedAt,
      indexedAt: data.indexedAt.present ? data.indexedAt.value : this.indexedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      accessSource: data.accessSource.present
          ? data.accessSource.value
          : this.accessSource,
      isAvailable:
          data.isAvailable.present ? data.isAvailable.value : this.isAvailable,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      contentFingerprint: data.contentFingerprint.present
          ? data.contentFingerprint.value
          : this.contentFingerprint,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FileEntity(')
          ..write('id: $id, ')
          ..write('deviceUuid: $deviceUuid, ')
          ..write('sourceKey: $sourceKey, ')
          ..write('sourceGroup: $sourceGroup, ')
          ..write('fileName: $fileName, ')
          ..write('extension: $extension, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('category: $category, ')
          ..write('contentUri: $contentUri, ')
          ..write('accessiblePath: $accessiblePath, ')
          ..write('modifiedAt: $modifiedAt, ')
          ..write('indexedAt: $indexedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('accessSource: $accessSource, ')
          ..write('isAvailable: $isAvailable, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('contentFingerprint: $contentFingerprint')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      deviceUuid,
      sourceKey,
      sourceGroup,
      fileName,
      extension,
      sizeBytes,
      category,
      contentUri,
      accessiblePath,
      modifiedAt,
      indexedAt,
      updatedAt,
      accessSource,
      isAvailable,
      isDeleted,
      syncStatus,
      contentFingerprint);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FileEntity &&
          other.id == this.id &&
          other.deviceUuid == this.deviceUuid &&
          other.sourceKey == this.sourceKey &&
          other.sourceGroup == this.sourceGroup &&
          other.fileName == this.fileName &&
          other.extension == this.extension &&
          other.sizeBytes == this.sizeBytes &&
          other.category == this.category &&
          other.contentUri == this.contentUri &&
          other.accessiblePath == this.accessiblePath &&
          other.modifiedAt == this.modifiedAt &&
          other.indexedAt == this.indexedAt &&
          other.updatedAt == this.updatedAt &&
          other.accessSource == this.accessSource &&
          other.isAvailable == this.isAvailable &&
          other.isDeleted == this.isDeleted &&
          other.syncStatus == this.syncStatus &&
          other.contentFingerprint == this.contentFingerprint);
}

class FilesCompanion extends UpdateCompanion<FileEntity> {
  final Value<String> id;
  final Value<String> deviceUuid;
  final Value<String> sourceKey;
  final Value<String> sourceGroup;
  final Value<String> fileName;
  final Value<String> extension;
  final Value<int> sizeBytes;
  final Value<String> category;
  final Value<String> contentUri;
  final Value<String?> accessiblePath;
  final Value<DateTime> modifiedAt;
  final Value<DateTime> indexedAt;
  final Value<DateTime> updatedAt;
  final Value<String> accessSource;
  final Value<bool> isAvailable;
  final Value<bool> isDeleted;
  final Value<String> syncStatus;
  final Value<String?> contentFingerprint;
  final Value<int> rowid;
  const FilesCompanion({
    this.id = const Value.absent(),
    this.deviceUuid = const Value.absent(),
    this.sourceKey = const Value.absent(),
    this.sourceGroup = const Value.absent(),
    this.fileName = const Value.absent(),
    this.extension = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.category = const Value.absent(),
    this.contentUri = const Value.absent(),
    this.accessiblePath = const Value.absent(),
    this.modifiedAt = const Value.absent(),
    this.indexedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.accessSource = const Value.absent(),
    this.isAvailable = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.contentFingerprint = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FilesCompanion.insert({
    required String id,
    required String deviceUuid,
    required String sourceKey,
    required String sourceGroup,
    required String fileName,
    required String extension,
    required int sizeBytes,
    required String category,
    required String contentUri,
    this.accessiblePath = const Value.absent(),
    required DateTime modifiedAt,
    required DateTime indexedAt,
    required DateTime updatedAt,
    required String accessSource,
    this.isAvailable = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.contentFingerprint = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        deviceUuid = Value(deviceUuid),
        sourceKey = Value(sourceKey),
        sourceGroup = Value(sourceGroup),
        fileName = Value(fileName),
        extension = Value(extension),
        sizeBytes = Value(sizeBytes),
        category = Value(category),
        contentUri = Value(contentUri),
        modifiedAt = Value(modifiedAt),
        indexedAt = Value(indexedAt),
        updatedAt = Value(updatedAt),
        accessSource = Value(accessSource);
  static Insertable<FileEntity> custom({
    Expression<String>? id,
    Expression<String>? deviceUuid,
    Expression<String>? sourceKey,
    Expression<String>? sourceGroup,
    Expression<String>? fileName,
    Expression<String>? extension,
    Expression<int>? sizeBytes,
    Expression<String>? category,
    Expression<String>? contentUri,
    Expression<String>? accessiblePath,
    Expression<DateTime>? modifiedAt,
    Expression<DateTime>? indexedAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? accessSource,
    Expression<bool>? isAvailable,
    Expression<bool>? isDeleted,
    Expression<String>? syncStatus,
    Expression<String>? contentFingerprint,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceUuid != null) 'device_uuid': deviceUuid,
      if (sourceKey != null) 'source_key': sourceKey,
      if (sourceGroup != null) 'source_group': sourceGroup,
      if (fileName != null) 'file_name': fileName,
      if (extension != null) 'extension': extension,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (category != null) 'category': category,
      if (contentUri != null) 'content_uri': contentUri,
      if (accessiblePath != null) 'accessible_path': accessiblePath,
      if (modifiedAt != null) 'modified_at': modifiedAt,
      if (indexedAt != null) 'indexed_at': indexedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (accessSource != null) 'access_source': accessSource,
      if (isAvailable != null) 'is_available': isAvailable,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (contentFingerprint != null) 'content_fingerprint': contentFingerprint,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? deviceUuid,
      Value<String>? sourceKey,
      Value<String>? sourceGroup,
      Value<String>? fileName,
      Value<String>? extension,
      Value<int>? sizeBytes,
      Value<String>? category,
      Value<String>? contentUri,
      Value<String?>? accessiblePath,
      Value<DateTime>? modifiedAt,
      Value<DateTime>? indexedAt,
      Value<DateTime>? updatedAt,
      Value<String>? accessSource,
      Value<bool>? isAvailable,
      Value<bool>? isDeleted,
      Value<String>? syncStatus,
      Value<String?>? contentFingerprint,
      Value<int>? rowid}) {
    return FilesCompanion(
      id: id ?? this.id,
      deviceUuid: deviceUuid ?? this.deviceUuid,
      sourceKey: sourceKey ?? this.sourceKey,
      sourceGroup: sourceGroup ?? this.sourceGroup,
      fileName: fileName ?? this.fileName,
      extension: extension ?? this.extension,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      category: category ?? this.category,
      contentUri: contentUri ?? this.contentUri,
      accessiblePath: accessiblePath ?? this.accessiblePath,
      modifiedAt: modifiedAt ?? this.modifiedAt,
      indexedAt: indexedAt ?? this.indexedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      accessSource: accessSource ?? this.accessSource,
      isAvailable: isAvailable ?? this.isAvailable,
      isDeleted: isDeleted ?? this.isDeleted,
      syncStatus: syncStatus ?? this.syncStatus,
      contentFingerprint: contentFingerprint ?? this.contentFingerprint,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (deviceUuid.present) {
      map['device_uuid'] = Variable<String>(deviceUuid.value);
    }
    if (sourceKey.present) {
      map['source_key'] = Variable<String>(sourceKey.value);
    }
    if (sourceGroup.present) {
      map['source_group'] = Variable<String>(sourceGroup.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (extension.present) {
      map['extension'] = Variable<String>(extension.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (contentUri.present) {
      map['content_uri'] = Variable<String>(contentUri.value);
    }
    if (accessiblePath.present) {
      map['accessible_path'] = Variable<String>(accessiblePath.value);
    }
    if (modifiedAt.present) {
      map['modified_at'] = Variable<DateTime>(modifiedAt.value);
    }
    if (indexedAt.present) {
      map['indexed_at'] = Variable<DateTime>(indexedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (accessSource.present) {
      map['access_source'] = Variable<String>(accessSource.value);
    }
    if (isAvailable.present) {
      map['is_available'] = Variable<bool>(isAvailable.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (contentFingerprint.present) {
      map['content_fingerprint'] = Variable<String>(contentFingerprint.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FilesCompanion(')
          ..write('id: $id, ')
          ..write('deviceUuid: $deviceUuid, ')
          ..write('sourceKey: $sourceKey, ')
          ..write('sourceGroup: $sourceGroup, ')
          ..write('fileName: $fileName, ')
          ..write('extension: $extension, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('category: $category, ')
          ..write('contentUri: $contentUri, ')
          ..write('accessiblePath: $accessiblePath, ')
          ..write('modifiedAt: $modifiedAt, ')
          ..write('indexedAt: $indexedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('accessSource: $accessSource, ')
          ..write('isAvailable: $isAvailable, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('contentFingerprint: $contentFingerprint, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingChangesTable extends PendingChanges
    with TableInfo<$PendingChangesTable, PendingChangeEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingChangesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _fileIdMeta = const VerificationMeta('fileId');
  @override
  late final GeneratedColumn<String> fileId = GeneratedColumn<String>(
      'file_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _deviceUuidMeta =
      const VerificationMeta('deviceUuid');
  @override
  late final GeneratedColumn<String> deviceUuid = GeneratedColumn<String>(
      'device_uuid', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _retryCountMeta =
      const VerificationMeta('retryCount');
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
      'retry_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        fileId,
        deviceUuid,
        operation,
        createdAt,
        retryCount,
        lastError,
        version
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_changes';
  @override
  VerificationContext validateIntegrity(
      Insertable<PendingChangeEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('file_id')) {
      context.handle(_fileIdMeta,
          fileId.isAcceptableOrUnknown(data['file_id']!, _fileIdMeta));
    } else if (isInserting) {
      context.missing(_fileIdMeta);
    }
    if (data.containsKey('device_uuid')) {
      context.handle(
          _deviceUuidMeta,
          deviceUuid.isAcceptableOrUnknown(
              data['device_uuid']!, _deviceUuidMeta));
    } else if (isInserting) {
      context.missing(_deviceUuidMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
          _retryCountMeta,
          retryCount.isAcceptableOrUnknown(
              data['retry_count']!, _retryCountMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PendingChangeEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingChangeEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      fileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_id'])!,
      deviceUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_uuid'])!,
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      retryCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}retry_count'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
    );
  }

  @override
  $PendingChangesTable createAlias(String alias) {
    return $PendingChangesTable(attachedDatabase, alias);
  }
}

class PendingChangeEntity extends DataClass
    implements Insertable<PendingChangeEntity> {
  final int id;
  final String fileId;
  final String deviceUuid;
  final String operation;
  final DateTime createdAt;
  final int retryCount;
  final String? lastError;

  /// Bumped on every merge; an ACK only removes the row if the version is
  /// unchanged, so a change made during upload is never lost.
  final int version;
  const PendingChangeEntity(
      {required this.id,
      required this.fileId,
      required this.deviceUuid,
      required this.operation,
      required this.createdAt,
      required this.retryCount,
      this.lastError,
      required this.version});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['file_id'] = Variable<String>(fileId);
    map['device_uuid'] = Variable<String>(deviceUuid);
    map['operation'] = Variable<String>(operation);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['version'] = Variable<int>(version);
    return map;
  }

  PendingChangesCompanion toCompanion(bool nullToAbsent) {
    return PendingChangesCompanion(
      id: Value(id),
      fileId: Value(fileId),
      deviceUuid: Value(deviceUuid),
      operation: Value(operation),
      createdAt: Value(createdAt),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      version: Value(version),
    );
  }

  factory PendingChangeEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingChangeEntity(
      id: serializer.fromJson<int>(json['id']),
      fileId: serializer.fromJson<String>(json['fileId']),
      deviceUuid: serializer.fromJson<String>(json['deviceUuid']),
      operation: serializer.fromJson<String>(json['operation']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      version: serializer.fromJson<int>(json['version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fileId': serializer.toJson<String>(fileId),
      'deviceUuid': serializer.toJson<String>(deviceUuid),
      'operation': serializer.toJson<String>(operation),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
      'version': serializer.toJson<int>(version),
    };
  }

  PendingChangeEntity copyWith(
          {int? id,
          String? fileId,
          String? deviceUuid,
          String? operation,
          DateTime? createdAt,
          int? retryCount,
          Value<String?> lastError = const Value.absent(),
          int? version}) =>
      PendingChangeEntity(
        id: id ?? this.id,
        fileId: fileId ?? this.fileId,
        deviceUuid: deviceUuid ?? this.deviceUuid,
        operation: operation ?? this.operation,
        createdAt: createdAt ?? this.createdAt,
        retryCount: retryCount ?? this.retryCount,
        lastError: lastError.present ? lastError.value : this.lastError,
        version: version ?? this.version,
      );
  PendingChangeEntity copyWithCompanion(PendingChangesCompanion data) {
    return PendingChangeEntity(
      id: data.id.present ? data.id.value : this.id,
      fileId: data.fileId.present ? data.fileId.value : this.fileId,
      deviceUuid:
          data.deviceUuid.present ? data.deviceUuid.value : this.deviceUuid,
      operation: data.operation.present ? data.operation.value : this.operation,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      retryCount:
          data.retryCount.present ? data.retryCount.value : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      version: data.version.present ? data.version.value : this.version,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingChangeEntity(')
          ..write('id: $id, ')
          ..write('fileId: $fileId, ')
          ..write('deviceUuid: $deviceUuid, ')
          ..write('operation: $operation, ')
          ..write('createdAt: $createdAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, fileId, deviceUuid, operation, createdAt,
      retryCount, lastError, version);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingChangeEntity &&
          other.id == this.id &&
          other.fileId == this.fileId &&
          other.deviceUuid == this.deviceUuid &&
          other.operation == this.operation &&
          other.createdAt == this.createdAt &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError &&
          other.version == this.version);
}

class PendingChangesCompanion extends UpdateCompanion<PendingChangeEntity> {
  final Value<int> id;
  final Value<String> fileId;
  final Value<String> deviceUuid;
  final Value<String> operation;
  final Value<DateTime> createdAt;
  final Value<int> retryCount;
  final Value<String?> lastError;
  final Value<int> version;
  const PendingChangesCompanion({
    this.id = const Value.absent(),
    this.fileId = const Value.absent(),
    this.deviceUuid = const Value.absent(),
    this.operation = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.version = const Value.absent(),
  });
  PendingChangesCompanion.insert({
    this.id = const Value.absent(),
    required String fileId,
    required String deviceUuid,
    required String operation,
    required DateTime createdAt,
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.version = const Value.absent(),
  })  : fileId = Value(fileId),
        deviceUuid = Value(deviceUuid),
        operation = Value(operation),
        createdAt = Value(createdAt);
  static Insertable<PendingChangeEntity> custom({
    Expression<int>? id,
    Expression<String>? fileId,
    Expression<String>? deviceUuid,
    Expression<String>? operation,
    Expression<DateTime>? createdAt,
    Expression<int>? retryCount,
    Expression<String>? lastError,
    Expression<int>? version,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fileId != null) 'file_id': fileId,
      if (deviceUuid != null) 'device_uuid': deviceUuid,
      if (operation != null) 'operation': operation,
      if (createdAt != null) 'created_at': createdAt,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
      if (version != null) 'version': version,
    });
  }

  PendingChangesCompanion copyWith(
      {Value<int>? id,
      Value<String>? fileId,
      Value<String>? deviceUuid,
      Value<String>? operation,
      Value<DateTime>? createdAt,
      Value<int>? retryCount,
      Value<String?>? lastError,
      Value<int>? version}) {
    return PendingChangesCompanion(
      id: id ?? this.id,
      fileId: fileId ?? this.fileId,
      deviceUuid: deviceUuid ?? this.deviceUuid,
      operation: operation ?? this.operation,
      createdAt: createdAt ?? this.createdAt,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
      version: version ?? this.version,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fileId.present) {
      map['file_id'] = Variable<String>(fileId.value);
    }
    if (deviceUuid.present) {
      map['device_uuid'] = Variable<String>(deviceUuid.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingChangesCompanion(')
          ..write('id: $id, ')
          ..write('fileId: $fileId, ')
          ..write('deviceUuid: $deviceUuid, ')
          ..write('operation: $operation, ')
          ..write('createdAt: $createdAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }
}

class $ScanStatesTable extends ScanStates
    with TableInfo<$ScanStatesTable, ScanStateEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScanStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _initialScanCompletedMeta =
      const VerificationMeta('initialScanCompleted');
  @override
  late final GeneratedColumn<bool> initialScanCompleted = GeneratedColumn<bool>(
      'initial_scan_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("initial_scan_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _lastFullScanAtMeta =
      const VerificationMeta('lastFullScanAt');
  @override
  late final GeneratedColumn<DateTime> lastFullScanAt =
      GeneratedColumn<DateTime>('last_full_scan_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastIncrementalScanAtMeta =
      const VerificationMeta('lastIncrementalScanAt');
  @override
  late final GeneratedColumn<DateTime> lastIncrementalScanAt =
      GeneratedColumn<DateTime>('last_incremental_scan_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastReconciliationAtMeta =
      const VerificationMeta('lastReconciliationAt');
  @override
  late final GeneratedColumn<DateTime> lastReconciliationAt =
      GeneratedColumn<DateTime>('last_reconciliation_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _scanStatusMeta =
      const VerificationMeta('scanStatus');
  @override
  late final GeneratedColumn<String> scanStatus = GeneratedColumn<String>(
      'scan_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('idle'));
  static const VerificationMeta _permissionStatusMeta =
      const VerificationMeta('permissionStatus');
  @override
  late final GeneratedColumn<String> permissionStatus = GeneratedColumn<String>(
      'permission_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('unknown'));
  static const VerificationMeta _mediaGenerationMeta =
      const VerificationMeta('mediaGeneration');
  @override
  late final GeneratedColumn<int> mediaGeneration = GeneratedColumn<int>(
      'media_generation', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        initialScanCompleted,
        lastFullScanAt,
        lastIncrementalScanAt,
        lastReconciliationAt,
        scanStatus,
        permissionStatus,
        mediaGeneration
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scan_states';
  @override
  VerificationContext validateIntegrity(Insertable<ScanStateEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('initial_scan_completed')) {
      context.handle(
          _initialScanCompletedMeta,
          initialScanCompleted.isAcceptableOrUnknown(
              data['initial_scan_completed']!, _initialScanCompletedMeta));
    }
    if (data.containsKey('last_full_scan_at')) {
      context.handle(
          _lastFullScanAtMeta,
          lastFullScanAt.isAcceptableOrUnknown(
              data['last_full_scan_at']!, _lastFullScanAtMeta));
    }
    if (data.containsKey('last_incremental_scan_at')) {
      context.handle(
          _lastIncrementalScanAtMeta,
          lastIncrementalScanAt.isAcceptableOrUnknown(
              data['last_incremental_scan_at']!, _lastIncrementalScanAtMeta));
    }
    if (data.containsKey('last_reconciliation_at')) {
      context.handle(
          _lastReconciliationAtMeta,
          lastReconciliationAt.isAcceptableOrUnknown(
              data['last_reconciliation_at']!, _lastReconciliationAtMeta));
    }
    if (data.containsKey('scan_status')) {
      context.handle(
          _scanStatusMeta,
          scanStatus.isAcceptableOrUnknown(
              data['scan_status']!, _scanStatusMeta));
    }
    if (data.containsKey('permission_status')) {
      context.handle(
          _permissionStatusMeta,
          permissionStatus.isAcceptableOrUnknown(
              data['permission_status']!, _permissionStatusMeta));
    }
    if (data.containsKey('media_generation')) {
      context.handle(
          _mediaGenerationMeta,
          mediaGeneration.isAcceptableOrUnknown(
              data['media_generation']!, _mediaGenerationMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScanStateEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScanStateEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      initialScanCompleted: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}initial_scan_completed'])!,
      lastFullScanAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_full_scan_at']),
      lastIncrementalScanAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}last_incremental_scan_at']),
      lastReconciliationAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}last_reconciliation_at']),
      scanStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}scan_status'])!,
      permissionStatus: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}permission_status'])!,
      mediaGeneration: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}media_generation']),
    );
  }

  @override
  $ScanStatesTable createAlias(String alias) {
    return $ScanStatesTable(attachedDatabase, alias);
  }
}

class ScanStateEntity extends DataClass implements Insertable<ScanStateEntity> {
  final int id;
  final bool initialScanCompleted;
  final DateTime? lastFullScanAt;
  final DateTime? lastIncrementalScanAt;
  final DateTime? lastReconciliationAt;
  final String scanStatus;
  final String permissionStatus;
  final int? mediaGeneration;
  const ScanStateEntity(
      {required this.id,
      required this.initialScanCompleted,
      this.lastFullScanAt,
      this.lastIncrementalScanAt,
      this.lastReconciliationAt,
      required this.scanStatus,
      required this.permissionStatus,
      this.mediaGeneration});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['initial_scan_completed'] = Variable<bool>(initialScanCompleted);
    if (!nullToAbsent || lastFullScanAt != null) {
      map['last_full_scan_at'] = Variable<DateTime>(lastFullScanAt);
    }
    if (!nullToAbsent || lastIncrementalScanAt != null) {
      map['last_incremental_scan_at'] =
          Variable<DateTime>(lastIncrementalScanAt);
    }
    if (!nullToAbsent || lastReconciliationAt != null) {
      map['last_reconciliation_at'] = Variable<DateTime>(lastReconciliationAt);
    }
    map['scan_status'] = Variable<String>(scanStatus);
    map['permission_status'] = Variable<String>(permissionStatus);
    if (!nullToAbsent || mediaGeneration != null) {
      map['media_generation'] = Variable<int>(mediaGeneration);
    }
    return map;
  }

  ScanStatesCompanion toCompanion(bool nullToAbsent) {
    return ScanStatesCompanion(
      id: Value(id),
      initialScanCompleted: Value(initialScanCompleted),
      lastFullScanAt: lastFullScanAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastFullScanAt),
      lastIncrementalScanAt: lastIncrementalScanAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastIncrementalScanAt),
      lastReconciliationAt: lastReconciliationAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReconciliationAt),
      scanStatus: Value(scanStatus),
      permissionStatus: Value(permissionStatus),
      mediaGeneration: mediaGeneration == null && nullToAbsent
          ? const Value.absent()
          : Value(mediaGeneration),
    );
  }

  factory ScanStateEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScanStateEntity(
      id: serializer.fromJson<int>(json['id']),
      initialScanCompleted:
          serializer.fromJson<bool>(json['initialScanCompleted']),
      lastFullScanAt: serializer.fromJson<DateTime?>(json['lastFullScanAt']),
      lastIncrementalScanAt:
          serializer.fromJson<DateTime?>(json['lastIncrementalScanAt']),
      lastReconciliationAt:
          serializer.fromJson<DateTime?>(json['lastReconciliationAt']),
      scanStatus: serializer.fromJson<String>(json['scanStatus']),
      permissionStatus: serializer.fromJson<String>(json['permissionStatus']),
      mediaGeneration: serializer.fromJson<int?>(json['mediaGeneration']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'initialScanCompleted': serializer.toJson<bool>(initialScanCompleted),
      'lastFullScanAt': serializer.toJson<DateTime?>(lastFullScanAt),
      'lastIncrementalScanAt':
          serializer.toJson<DateTime?>(lastIncrementalScanAt),
      'lastReconciliationAt':
          serializer.toJson<DateTime?>(lastReconciliationAt),
      'scanStatus': serializer.toJson<String>(scanStatus),
      'permissionStatus': serializer.toJson<String>(permissionStatus),
      'mediaGeneration': serializer.toJson<int?>(mediaGeneration),
    };
  }

  ScanStateEntity copyWith(
          {int? id,
          bool? initialScanCompleted,
          Value<DateTime?> lastFullScanAt = const Value.absent(),
          Value<DateTime?> lastIncrementalScanAt = const Value.absent(),
          Value<DateTime?> lastReconciliationAt = const Value.absent(),
          String? scanStatus,
          String? permissionStatus,
          Value<int?> mediaGeneration = const Value.absent()}) =>
      ScanStateEntity(
        id: id ?? this.id,
        initialScanCompleted: initialScanCompleted ?? this.initialScanCompleted,
        lastFullScanAt:
            lastFullScanAt.present ? lastFullScanAt.value : this.lastFullScanAt,
        lastIncrementalScanAt: lastIncrementalScanAt.present
            ? lastIncrementalScanAt.value
            : this.lastIncrementalScanAt,
        lastReconciliationAt: lastReconciliationAt.present
            ? lastReconciliationAt.value
            : this.lastReconciliationAt,
        scanStatus: scanStatus ?? this.scanStatus,
        permissionStatus: permissionStatus ?? this.permissionStatus,
        mediaGeneration: mediaGeneration.present
            ? mediaGeneration.value
            : this.mediaGeneration,
      );
  ScanStateEntity copyWithCompanion(ScanStatesCompanion data) {
    return ScanStateEntity(
      id: data.id.present ? data.id.value : this.id,
      initialScanCompleted: data.initialScanCompleted.present
          ? data.initialScanCompleted.value
          : this.initialScanCompleted,
      lastFullScanAt: data.lastFullScanAt.present
          ? data.lastFullScanAt.value
          : this.lastFullScanAt,
      lastIncrementalScanAt: data.lastIncrementalScanAt.present
          ? data.lastIncrementalScanAt.value
          : this.lastIncrementalScanAt,
      lastReconciliationAt: data.lastReconciliationAt.present
          ? data.lastReconciliationAt.value
          : this.lastReconciliationAt,
      scanStatus:
          data.scanStatus.present ? data.scanStatus.value : this.scanStatus,
      permissionStatus: data.permissionStatus.present
          ? data.permissionStatus.value
          : this.permissionStatus,
      mediaGeneration: data.mediaGeneration.present
          ? data.mediaGeneration.value
          : this.mediaGeneration,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScanStateEntity(')
          ..write('id: $id, ')
          ..write('initialScanCompleted: $initialScanCompleted, ')
          ..write('lastFullScanAt: $lastFullScanAt, ')
          ..write('lastIncrementalScanAt: $lastIncrementalScanAt, ')
          ..write('lastReconciliationAt: $lastReconciliationAt, ')
          ..write('scanStatus: $scanStatus, ')
          ..write('permissionStatus: $permissionStatus, ')
          ..write('mediaGeneration: $mediaGeneration')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      initialScanCompleted,
      lastFullScanAt,
      lastIncrementalScanAt,
      lastReconciliationAt,
      scanStatus,
      permissionStatus,
      mediaGeneration);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScanStateEntity &&
          other.id == this.id &&
          other.initialScanCompleted == this.initialScanCompleted &&
          other.lastFullScanAt == this.lastFullScanAt &&
          other.lastIncrementalScanAt == this.lastIncrementalScanAt &&
          other.lastReconciliationAt == this.lastReconciliationAt &&
          other.scanStatus == this.scanStatus &&
          other.permissionStatus == this.permissionStatus &&
          other.mediaGeneration == this.mediaGeneration);
}

class ScanStatesCompanion extends UpdateCompanion<ScanStateEntity> {
  final Value<int> id;
  final Value<bool> initialScanCompleted;
  final Value<DateTime?> lastFullScanAt;
  final Value<DateTime?> lastIncrementalScanAt;
  final Value<DateTime?> lastReconciliationAt;
  final Value<String> scanStatus;
  final Value<String> permissionStatus;
  final Value<int?> mediaGeneration;
  const ScanStatesCompanion({
    this.id = const Value.absent(),
    this.initialScanCompleted = const Value.absent(),
    this.lastFullScanAt = const Value.absent(),
    this.lastIncrementalScanAt = const Value.absent(),
    this.lastReconciliationAt = const Value.absent(),
    this.scanStatus = const Value.absent(),
    this.permissionStatus = const Value.absent(),
    this.mediaGeneration = const Value.absent(),
  });
  ScanStatesCompanion.insert({
    this.id = const Value.absent(),
    this.initialScanCompleted = const Value.absent(),
    this.lastFullScanAt = const Value.absent(),
    this.lastIncrementalScanAt = const Value.absent(),
    this.lastReconciliationAt = const Value.absent(),
    this.scanStatus = const Value.absent(),
    this.permissionStatus = const Value.absent(),
    this.mediaGeneration = const Value.absent(),
  });
  static Insertable<ScanStateEntity> custom({
    Expression<int>? id,
    Expression<bool>? initialScanCompleted,
    Expression<DateTime>? lastFullScanAt,
    Expression<DateTime>? lastIncrementalScanAt,
    Expression<DateTime>? lastReconciliationAt,
    Expression<String>? scanStatus,
    Expression<String>? permissionStatus,
    Expression<int>? mediaGeneration,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (initialScanCompleted != null)
        'initial_scan_completed': initialScanCompleted,
      if (lastFullScanAt != null) 'last_full_scan_at': lastFullScanAt,
      if (lastIncrementalScanAt != null)
        'last_incremental_scan_at': lastIncrementalScanAt,
      if (lastReconciliationAt != null)
        'last_reconciliation_at': lastReconciliationAt,
      if (scanStatus != null) 'scan_status': scanStatus,
      if (permissionStatus != null) 'permission_status': permissionStatus,
      if (mediaGeneration != null) 'media_generation': mediaGeneration,
    });
  }

  ScanStatesCompanion copyWith(
      {Value<int>? id,
      Value<bool>? initialScanCompleted,
      Value<DateTime?>? lastFullScanAt,
      Value<DateTime?>? lastIncrementalScanAt,
      Value<DateTime?>? lastReconciliationAt,
      Value<String>? scanStatus,
      Value<String>? permissionStatus,
      Value<int?>? mediaGeneration}) {
    return ScanStatesCompanion(
      id: id ?? this.id,
      initialScanCompleted: initialScanCompleted ?? this.initialScanCompleted,
      lastFullScanAt: lastFullScanAt ?? this.lastFullScanAt,
      lastIncrementalScanAt:
          lastIncrementalScanAt ?? this.lastIncrementalScanAt,
      lastReconciliationAt: lastReconciliationAt ?? this.lastReconciliationAt,
      scanStatus: scanStatus ?? this.scanStatus,
      permissionStatus: permissionStatus ?? this.permissionStatus,
      mediaGeneration: mediaGeneration ?? this.mediaGeneration,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (initialScanCompleted.present) {
      map['initial_scan_completed'] =
          Variable<bool>(initialScanCompleted.value);
    }
    if (lastFullScanAt.present) {
      map['last_full_scan_at'] = Variable<DateTime>(lastFullScanAt.value);
    }
    if (lastIncrementalScanAt.present) {
      map['last_incremental_scan_at'] =
          Variable<DateTime>(lastIncrementalScanAt.value);
    }
    if (lastReconciliationAt.present) {
      map['last_reconciliation_at'] =
          Variable<DateTime>(lastReconciliationAt.value);
    }
    if (scanStatus.present) {
      map['scan_status'] = Variable<String>(scanStatus.value);
    }
    if (permissionStatus.present) {
      map['permission_status'] = Variable<String>(permissionStatus.value);
    }
    if (mediaGeneration.present) {
      map['media_generation'] = Variable<int>(mediaGeneration.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScanStatesCompanion(')
          ..write('id: $id, ')
          ..write('initialScanCompleted: $initialScanCompleted, ')
          ..write('lastFullScanAt: $lastFullScanAt, ')
          ..write('lastIncrementalScanAt: $lastIncrementalScanAt, ')
          ..write('lastReconciliationAt: $lastReconciliationAt, ')
          ..write('scanStatus: $scanStatus, ')
          ..write('permissionStatus: $permissionStatus, ')
          ..write('mediaGeneration: $mediaGeneration')
          ..write(')'))
        .toString();
  }
}

class $ScanHistoriesTable extends ScanHistories
    with TableInfo<$ScanHistoriesTable, ScanHistoryEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScanHistoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _scanTypeMeta =
      const VerificationMeta('scanType');
  @override
  late final GeneratedColumn<String> scanType = GeneratedColumn<String>(
      'scan_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalFilesMeta =
      const VerificationMeta('totalFiles');
  @override
  late final GeneratedColumn<int> totalFiles = GeneratedColumn<int>(
      'total_files', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _addedFilesMeta =
      const VerificationMeta('addedFiles');
  @override
  late final GeneratedColumn<int> addedFiles = GeneratedColumn<int>(
      'added_files', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _updatedFilesMeta =
      const VerificationMeta('updatedFiles');
  @override
  late final GeneratedColumn<int> updatedFiles = GeneratedColumn<int>(
      'updated_files', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _removedFilesMeta =
      const VerificationMeta('removedFiles');
  @override
  late final GeneratedColumn<int> removedFiles = GeneratedColumn<int>(
      'removed_files', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _scanDurationMsMeta =
      const VerificationMeta('scanDurationMs');
  @override
  late final GeneratedColumn<int> scanDurationMs = GeneratedColumn<int>(
      'scan_duration_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _scanDateMeta =
      const VerificationMeta('scanDate');
  @override
  late final GeneratedColumn<DateTime> scanDate = GeneratedColumn<DateTime>(
      'scan_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        scanType,
        totalFiles,
        addedFiles,
        updatedFiles,
        removedFiles,
        scanDurationMs,
        scanDate
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scan_histories';
  @override
  VerificationContext validateIntegrity(Insertable<ScanHistoryEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('scan_type')) {
      context.handle(_scanTypeMeta,
          scanType.isAcceptableOrUnknown(data['scan_type']!, _scanTypeMeta));
    } else if (isInserting) {
      context.missing(_scanTypeMeta);
    }
    if (data.containsKey('total_files')) {
      context.handle(
          _totalFilesMeta,
          totalFiles.isAcceptableOrUnknown(
              data['total_files']!, _totalFilesMeta));
    } else if (isInserting) {
      context.missing(_totalFilesMeta);
    }
    if (data.containsKey('added_files')) {
      context.handle(
          _addedFilesMeta,
          addedFiles.isAcceptableOrUnknown(
              data['added_files']!, _addedFilesMeta));
    } else if (isInserting) {
      context.missing(_addedFilesMeta);
    }
    if (data.containsKey('updated_files')) {
      context.handle(
          _updatedFilesMeta,
          updatedFiles.isAcceptableOrUnknown(
              data['updated_files']!, _updatedFilesMeta));
    } else if (isInserting) {
      context.missing(_updatedFilesMeta);
    }
    if (data.containsKey('removed_files')) {
      context.handle(
          _removedFilesMeta,
          removedFiles.isAcceptableOrUnknown(
              data['removed_files']!, _removedFilesMeta));
    } else if (isInserting) {
      context.missing(_removedFilesMeta);
    }
    if (data.containsKey('scan_duration_ms')) {
      context.handle(
          _scanDurationMsMeta,
          scanDurationMs.isAcceptableOrUnknown(
              data['scan_duration_ms']!, _scanDurationMsMeta));
    } else if (isInserting) {
      context.missing(_scanDurationMsMeta);
    }
    if (data.containsKey('scan_date')) {
      context.handle(_scanDateMeta,
          scanDate.isAcceptableOrUnknown(data['scan_date']!, _scanDateMeta));
    } else if (isInserting) {
      context.missing(_scanDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScanHistoryEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScanHistoryEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      scanType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}scan_type'])!,
      totalFiles: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_files'])!,
      addedFiles: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}added_files'])!,
      updatedFiles: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_files'])!,
      removedFiles: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}removed_files'])!,
      scanDurationMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}scan_duration_ms'])!,
      scanDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}scan_date'])!,
    );
  }

  @override
  $ScanHistoriesTable createAlias(String alias) {
    return $ScanHistoriesTable(attachedDatabase, alias);
  }
}

class ScanHistoryEntity extends DataClass
    implements Insertable<ScanHistoryEntity> {
  final int id;
  final String scanType;
  final int totalFiles;
  final int addedFiles;
  final int updatedFiles;
  final int removedFiles;
  final int scanDurationMs;
  final DateTime scanDate;
  const ScanHistoryEntity(
      {required this.id,
      required this.scanType,
      required this.totalFiles,
      required this.addedFiles,
      required this.updatedFiles,
      required this.removedFiles,
      required this.scanDurationMs,
      required this.scanDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['scan_type'] = Variable<String>(scanType);
    map['total_files'] = Variable<int>(totalFiles);
    map['added_files'] = Variable<int>(addedFiles);
    map['updated_files'] = Variable<int>(updatedFiles);
    map['removed_files'] = Variable<int>(removedFiles);
    map['scan_duration_ms'] = Variable<int>(scanDurationMs);
    map['scan_date'] = Variable<DateTime>(scanDate);
    return map;
  }

  ScanHistoriesCompanion toCompanion(bool nullToAbsent) {
    return ScanHistoriesCompanion(
      id: Value(id),
      scanType: Value(scanType),
      totalFiles: Value(totalFiles),
      addedFiles: Value(addedFiles),
      updatedFiles: Value(updatedFiles),
      removedFiles: Value(removedFiles),
      scanDurationMs: Value(scanDurationMs),
      scanDate: Value(scanDate),
    );
  }

  factory ScanHistoryEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScanHistoryEntity(
      id: serializer.fromJson<int>(json['id']),
      scanType: serializer.fromJson<String>(json['scanType']),
      totalFiles: serializer.fromJson<int>(json['totalFiles']),
      addedFiles: serializer.fromJson<int>(json['addedFiles']),
      updatedFiles: serializer.fromJson<int>(json['updatedFiles']),
      removedFiles: serializer.fromJson<int>(json['removedFiles']),
      scanDurationMs: serializer.fromJson<int>(json['scanDurationMs']),
      scanDate: serializer.fromJson<DateTime>(json['scanDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'scanType': serializer.toJson<String>(scanType),
      'totalFiles': serializer.toJson<int>(totalFiles),
      'addedFiles': serializer.toJson<int>(addedFiles),
      'updatedFiles': serializer.toJson<int>(updatedFiles),
      'removedFiles': serializer.toJson<int>(removedFiles),
      'scanDurationMs': serializer.toJson<int>(scanDurationMs),
      'scanDate': serializer.toJson<DateTime>(scanDate),
    };
  }

  ScanHistoryEntity copyWith(
          {int? id,
          String? scanType,
          int? totalFiles,
          int? addedFiles,
          int? updatedFiles,
          int? removedFiles,
          int? scanDurationMs,
          DateTime? scanDate}) =>
      ScanHistoryEntity(
        id: id ?? this.id,
        scanType: scanType ?? this.scanType,
        totalFiles: totalFiles ?? this.totalFiles,
        addedFiles: addedFiles ?? this.addedFiles,
        updatedFiles: updatedFiles ?? this.updatedFiles,
        removedFiles: removedFiles ?? this.removedFiles,
        scanDurationMs: scanDurationMs ?? this.scanDurationMs,
        scanDate: scanDate ?? this.scanDate,
      );
  ScanHistoryEntity copyWithCompanion(ScanHistoriesCompanion data) {
    return ScanHistoryEntity(
      id: data.id.present ? data.id.value : this.id,
      scanType: data.scanType.present ? data.scanType.value : this.scanType,
      totalFiles:
          data.totalFiles.present ? data.totalFiles.value : this.totalFiles,
      addedFiles:
          data.addedFiles.present ? data.addedFiles.value : this.addedFiles,
      updatedFiles: data.updatedFiles.present
          ? data.updatedFiles.value
          : this.updatedFiles,
      removedFiles: data.removedFiles.present
          ? data.removedFiles.value
          : this.removedFiles,
      scanDurationMs: data.scanDurationMs.present
          ? data.scanDurationMs.value
          : this.scanDurationMs,
      scanDate: data.scanDate.present ? data.scanDate.value : this.scanDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScanHistoryEntity(')
          ..write('id: $id, ')
          ..write('scanType: $scanType, ')
          ..write('totalFiles: $totalFiles, ')
          ..write('addedFiles: $addedFiles, ')
          ..write('updatedFiles: $updatedFiles, ')
          ..write('removedFiles: $removedFiles, ')
          ..write('scanDurationMs: $scanDurationMs, ')
          ..write('scanDate: $scanDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, scanType, totalFiles, addedFiles,
      updatedFiles, removedFiles, scanDurationMs, scanDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScanHistoryEntity &&
          other.id == this.id &&
          other.scanType == this.scanType &&
          other.totalFiles == this.totalFiles &&
          other.addedFiles == this.addedFiles &&
          other.updatedFiles == this.updatedFiles &&
          other.removedFiles == this.removedFiles &&
          other.scanDurationMs == this.scanDurationMs &&
          other.scanDate == this.scanDate);
}

class ScanHistoriesCompanion extends UpdateCompanion<ScanHistoryEntity> {
  final Value<int> id;
  final Value<String> scanType;
  final Value<int> totalFiles;
  final Value<int> addedFiles;
  final Value<int> updatedFiles;
  final Value<int> removedFiles;
  final Value<int> scanDurationMs;
  final Value<DateTime> scanDate;
  const ScanHistoriesCompanion({
    this.id = const Value.absent(),
    this.scanType = const Value.absent(),
    this.totalFiles = const Value.absent(),
    this.addedFiles = const Value.absent(),
    this.updatedFiles = const Value.absent(),
    this.removedFiles = const Value.absent(),
    this.scanDurationMs = const Value.absent(),
    this.scanDate = const Value.absent(),
  });
  ScanHistoriesCompanion.insert({
    this.id = const Value.absent(),
    required String scanType,
    required int totalFiles,
    required int addedFiles,
    required int updatedFiles,
    required int removedFiles,
    required int scanDurationMs,
    required DateTime scanDate,
  })  : scanType = Value(scanType),
        totalFiles = Value(totalFiles),
        addedFiles = Value(addedFiles),
        updatedFiles = Value(updatedFiles),
        removedFiles = Value(removedFiles),
        scanDurationMs = Value(scanDurationMs),
        scanDate = Value(scanDate);
  static Insertable<ScanHistoryEntity> custom({
    Expression<int>? id,
    Expression<String>? scanType,
    Expression<int>? totalFiles,
    Expression<int>? addedFiles,
    Expression<int>? updatedFiles,
    Expression<int>? removedFiles,
    Expression<int>? scanDurationMs,
    Expression<DateTime>? scanDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scanType != null) 'scan_type': scanType,
      if (totalFiles != null) 'total_files': totalFiles,
      if (addedFiles != null) 'added_files': addedFiles,
      if (updatedFiles != null) 'updated_files': updatedFiles,
      if (removedFiles != null) 'removed_files': removedFiles,
      if (scanDurationMs != null) 'scan_duration_ms': scanDurationMs,
      if (scanDate != null) 'scan_date': scanDate,
    });
  }

  ScanHistoriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? scanType,
      Value<int>? totalFiles,
      Value<int>? addedFiles,
      Value<int>? updatedFiles,
      Value<int>? removedFiles,
      Value<int>? scanDurationMs,
      Value<DateTime>? scanDate}) {
    return ScanHistoriesCompanion(
      id: id ?? this.id,
      scanType: scanType ?? this.scanType,
      totalFiles: totalFiles ?? this.totalFiles,
      addedFiles: addedFiles ?? this.addedFiles,
      updatedFiles: updatedFiles ?? this.updatedFiles,
      removedFiles: removedFiles ?? this.removedFiles,
      scanDurationMs: scanDurationMs ?? this.scanDurationMs,
      scanDate: scanDate ?? this.scanDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (scanType.present) {
      map['scan_type'] = Variable<String>(scanType.value);
    }
    if (totalFiles.present) {
      map['total_files'] = Variable<int>(totalFiles.value);
    }
    if (addedFiles.present) {
      map['added_files'] = Variable<int>(addedFiles.value);
    }
    if (updatedFiles.present) {
      map['updated_files'] = Variable<int>(updatedFiles.value);
    }
    if (removedFiles.present) {
      map['removed_files'] = Variable<int>(removedFiles.value);
    }
    if (scanDurationMs.present) {
      map['scan_duration_ms'] = Variable<int>(scanDurationMs.value);
    }
    if (scanDate.present) {
      map['scan_date'] = Variable<DateTime>(scanDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScanHistoriesCompanion(')
          ..write('id: $id, ')
          ..write('scanType: $scanType, ')
          ..write('totalFiles: $totalFiles, ')
          ..write('addedFiles: $addedFiles, ')
          ..write('updatedFiles: $updatedFiles, ')
          ..write('removedFiles: $removedFiles, ')
          ..write('scanDurationMs: $scanDurationMs, ')
          ..write('scanDate: $scanDate')
          ..write(')'))
        .toString();
  }
}

class $SyncHistoriesTable extends SyncHistories
    with TableInfo<$SyncHistoriesTable, SyncHistoryEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncHistoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _deviceUuidMeta =
      const VerificationMeta('deviceUuid');
  @override
  late final GeneratedColumn<String> deviceUuid = GeneratedColumn<String>(
      'device_uuid', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _syncStartedAtMeta =
      const VerificationMeta('syncStartedAt');
  @override
  late final GeneratedColumn<DateTime> syncStartedAt =
      GeneratedColumn<DateTime>('sync_started_at', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncCompletedAtMeta =
      const VerificationMeta('syncCompletedAt');
  @override
  late final GeneratedColumn<DateTime> syncCompletedAt =
      GeneratedColumn<DateTime>('sync_completed_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _objectsSentMeta =
      const VerificationMeta('objectsSent');
  @override
  late final GeneratedColumn<int> objectsSent = GeneratedColumn<int>(
      'objects_sent', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _objectsAcknowledgedMeta =
      const VerificationMeta('objectsAcknowledged');
  @override
  late final GeneratedColumn<int> objectsAcknowledged = GeneratedColumn<int>(
      'objects_acknowledged', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _errorMessageMeta =
      const VerificationMeta('errorMessage');
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
      'error_message', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        deviceUuid,
        syncStartedAt,
        syncCompletedAt,
        objectsSent,
        objectsAcknowledged,
        syncStatus,
        errorMessage
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_histories';
  @override
  VerificationContext validateIntegrity(Insertable<SyncHistoryEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('device_uuid')) {
      context.handle(
          _deviceUuidMeta,
          deviceUuid.isAcceptableOrUnknown(
              data['device_uuid']!, _deviceUuidMeta));
    } else if (isInserting) {
      context.missing(_deviceUuidMeta);
    }
    if (data.containsKey('sync_started_at')) {
      context.handle(
          _syncStartedAtMeta,
          syncStartedAt.isAcceptableOrUnknown(
              data['sync_started_at']!, _syncStartedAtMeta));
    } else if (isInserting) {
      context.missing(_syncStartedAtMeta);
    }
    if (data.containsKey('sync_completed_at')) {
      context.handle(
          _syncCompletedAtMeta,
          syncCompletedAt.isAcceptableOrUnknown(
              data['sync_completed_at']!, _syncCompletedAtMeta));
    }
    if (data.containsKey('objects_sent')) {
      context.handle(
          _objectsSentMeta,
          objectsSent.isAcceptableOrUnknown(
              data['objects_sent']!, _objectsSentMeta));
    }
    if (data.containsKey('objects_acknowledged')) {
      context.handle(
          _objectsAcknowledgedMeta,
          objectsAcknowledged.isAcceptableOrUnknown(
              data['objects_acknowledged']!, _objectsAcknowledgedMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    } else if (isInserting) {
      context.missing(_syncStatusMeta);
    }
    if (data.containsKey('error_message')) {
      context.handle(
          _errorMessageMeta,
          errorMessage.isAcceptableOrUnknown(
              data['error_message']!, _errorMessageMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncHistoryEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncHistoryEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      deviceUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_uuid'])!,
      syncStartedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}sync_started_at'])!,
      syncCompletedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}sync_completed_at']),
      objectsSent: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}objects_sent'])!,
      objectsAcknowledged: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}objects_acknowledged'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      errorMessage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}error_message']),
    );
  }

  @override
  $SyncHistoriesTable createAlias(String alias) {
    return $SyncHistoriesTable(attachedDatabase, alias);
  }
}

class SyncHistoryEntity extends DataClass
    implements Insertable<SyncHistoryEntity> {
  final int id;
  final String deviceUuid;
  final DateTime syncStartedAt;
  final DateTime? syncCompletedAt;
  final int objectsSent;
  final int objectsAcknowledged;
  final String syncStatus;
  final String? errorMessage;
  const SyncHistoryEntity(
      {required this.id,
      required this.deviceUuid,
      required this.syncStartedAt,
      this.syncCompletedAt,
      required this.objectsSent,
      required this.objectsAcknowledged,
      required this.syncStatus,
      this.errorMessage});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['device_uuid'] = Variable<String>(deviceUuid);
    map['sync_started_at'] = Variable<DateTime>(syncStartedAt);
    if (!nullToAbsent || syncCompletedAt != null) {
      map['sync_completed_at'] = Variable<DateTime>(syncCompletedAt);
    }
    map['objects_sent'] = Variable<int>(objectsSent);
    map['objects_acknowledged'] = Variable<int>(objectsAcknowledged);
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    return map;
  }

  SyncHistoriesCompanion toCompanion(bool nullToAbsent) {
    return SyncHistoriesCompanion(
      id: Value(id),
      deviceUuid: Value(deviceUuid),
      syncStartedAt: Value(syncStartedAt),
      syncCompletedAt: syncCompletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncCompletedAt),
      objectsSent: Value(objectsSent),
      objectsAcknowledged: Value(objectsAcknowledged),
      syncStatus: Value(syncStatus),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
    );
  }

  factory SyncHistoryEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncHistoryEntity(
      id: serializer.fromJson<int>(json['id']),
      deviceUuid: serializer.fromJson<String>(json['deviceUuid']),
      syncStartedAt: serializer.fromJson<DateTime>(json['syncStartedAt']),
      syncCompletedAt: serializer.fromJson<DateTime?>(json['syncCompletedAt']),
      objectsSent: serializer.fromJson<int>(json['objectsSent']),
      objectsAcknowledged:
          serializer.fromJson<int>(json['objectsAcknowledged']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'deviceUuid': serializer.toJson<String>(deviceUuid),
      'syncStartedAt': serializer.toJson<DateTime>(syncStartedAt),
      'syncCompletedAt': serializer.toJson<DateTime?>(syncCompletedAt),
      'objectsSent': serializer.toJson<int>(objectsSent),
      'objectsAcknowledged': serializer.toJson<int>(objectsAcknowledged),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'errorMessage': serializer.toJson<String?>(errorMessage),
    };
  }

  SyncHistoryEntity copyWith(
          {int? id,
          String? deviceUuid,
          DateTime? syncStartedAt,
          Value<DateTime?> syncCompletedAt = const Value.absent(),
          int? objectsSent,
          int? objectsAcknowledged,
          String? syncStatus,
          Value<String?> errorMessage = const Value.absent()}) =>
      SyncHistoryEntity(
        id: id ?? this.id,
        deviceUuid: deviceUuid ?? this.deviceUuid,
        syncStartedAt: syncStartedAt ?? this.syncStartedAt,
        syncCompletedAt: syncCompletedAt.present
            ? syncCompletedAt.value
            : this.syncCompletedAt,
        objectsSent: objectsSent ?? this.objectsSent,
        objectsAcknowledged: objectsAcknowledged ?? this.objectsAcknowledged,
        syncStatus: syncStatus ?? this.syncStatus,
        errorMessage:
            errorMessage.present ? errorMessage.value : this.errorMessage,
      );
  SyncHistoryEntity copyWithCompanion(SyncHistoriesCompanion data) {
    return SyncHistoryEntity(
      id: data.id.present ? data.id.value : this.id,
      deviceUuid:
          data.deviceUuid.present ? data.deviceUuid.value : this.deviceUuid,
      syncStartedAt: data.syncStartedAt.present
          ? data.syncStartedAt.value
          : this.syncStartedAt,
      syncCompletedAt: data.syncCompletedAt.present
          ? data.syncCompletedAt.value
          : this.syncCompletedAt,
      objectsSent:
          data.objectsSent.present ? data.objectsSent.value : this.objectsSent,
      objectsAcknowledged: data.objectsAcknowledged.present
          ? data.objectsAcknowledged.value
          : this.objectsAcknowledged,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncHistoryEntity(')
          ..write('id: $id, ')
          ..write('deviceUuid: $deviceUuid, ')
          ..write('syncStartedAt: $syncStartedAt, ')
          ..write('syncCompletedAt: $syncCompletedAt, ')
          ..write('objectsSent: $objectsSent, ')
          ..write('objectsAcknowledged: $objectsAcknowledged, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('errorMessage: $errorMessage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      deviceUuid,
      syncStartedAt,
      syncCompletedAt,
      objectsSent,
      objectsAcknowledged,
      syncStatus,
      errorMessage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncHistoryEntity &&
          other.id == this.id &&
          other.deviceUuid == this.deviceUuid &&
          other.syncStartedAt == this.syncStartedAt &&
          other.syncCompletedAt == this.syncCompletedAt &&
          other.objectsSent == this.objectsSent &&
          other.objectsAcknowledged == this.objectsAcknowledged &&
          other.syncStatus == this.syncStatus &&
          other.errorMessage == this.errorMessage);
}

class SyncHistoriesCompanion extends UpdateCompanion<SyncHistoryEntity> {
  final Value<int> id;
  final Value<String> deviceUuid;
  final Value<DateTime> syncStartedAt;
  final Value<DateTime?> syncCompletedAt;
  final Value<int> objectsSent;
  final Value<int> objectsAcknowledged;
  final Value<String> syncStatus;
  final Value<String?> errorMessage;
  const SyncHistoriesCompanion({
    this.id = const Value.absent(),
    this.deviceUuid = const Value.absent(),
    this.syncStartedAt = const Value.absent(),
    this.syncCompletedAt = const Value.absent(),
    this.objectsSent = const Value.absent(),
    this.objectsAcknowledged = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.errorMessage = const Value.absent(),
  });
  SyncHistoriesCompanion.insert({
    this.id = const Value.absent(),
    required String deviceUuid,
    required DateTime syncStartedAt,
    this.syncCompletedAt = const Value.absent(),
    this.objectsSent = const Value.absent(),
    this.objectsAcknowledged = const Value.absent(),
    required String syncStatus,
    this.errorMessage = const Value.absent(),
  })  : deviceUuid = Value(deviceUuid),
        syncStartedAt = Value(syncStartedAt),
        syncStatus = Value(syncStatus);
  static Insertable<SyncHistoryEntity> custom({
    Expression<int>? id,
    Expression<String>? deviceUuid,
    Expression<DateTime>? syncStartedAt,
    Expression<DateTime>? syncCompletedAt,
    Expression<int>? objectsSent,
    Expression<int>? objectsAcknowledged,
    Expression<String>? syncStatus,
    Expression<String>? errorMessage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceUuid != null) 'device_uuid': deviceUuid,
      if (syncStartedAt != null) 'sync_started_at': syncStartedAt,
      if (syncCompletedAt != null) 'sync_completed_at': syncCompletedAt,
      if (objectsSent != null) 'objects_sent': objectsSent,
      if (objectsAcknowledged != null)
        'objects_acknowledged': objectsAcknowledged,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (errorMessage != null) 'error_message': errorMessage,
    });
  }

  SyncHistoriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? deviceUuid,
      Value<DateTime>? syncStartedAt,
      Value<DateTime?>? syncCompletedAt,
      Value<int>? objectsSent,
      Value<int>? objectsAcknowledged,
      Value<String>? syncStatus,
      Value<String?>? errorMessage}) {
    return SyncHistoriesCompanion(
      id: id ?? this.id,
      deviceUuid: deviceUuid ?? this.deviceUuid,
      syncStartedAt: syncStartedAt ?? this.syncStartedAt,
      syncCompletedAt: syncCompletedAt ?? this.syncCompletedAt,
      objectsSent: objectsSent ?? this.objectsSent,
      objectsAcknowledged: objectsAcknowledged ?? this.objectsAcknowledged,
      syncStatus: syncStatus ?? this.syncStatus,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (deviceUuid.present) {
      map['device_uuid'] = Variable<String>(deviceUuid.value);
    }
    if (syncStartedAt.present) {
      map['sync_started_at'] = Variable<DateTime>(syncStartedAt.value);
    }
    if (syncCompletedAt.present) {
      map['sync_completed_at'] = Variable<DateTime>(syncCompletedAt.value);
    }
    if (objectsSent.present) {
      map['objects_sent'] = Variable<int>(objectsSent.value);
    }
    if (objectsAcknowledged.present) {
      map['objects_acknowledged'] = Variable<int>(objectsAcknowledged.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncHistoriesCompanion(')
          ..write('id: $id, ')
          ..write('deviceUuid: $deviceUuid, ')
          ..write('syncStartedAt: $syncStartedAt, ')
          ..write('syncCompletedAt: $syncCompletedAt, ')
          ..write('objectsSent: $objectsSent, ')
          ..write('objectsAcknowledged: $objectsAcknowledged, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('errorMessage: $errorMessage')
          ..write(')'))
        .toString();
  }
}

class $LockRowsTable extends LockRows
    with TableInfo<$LockRowsTable, LockRowEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LockRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _expiresAtMsMeta =
      const VerificationMeta('expiresAtMs');
  @override
  late final GeneratedColumn<int> expiresAtMs = GeneratedColumn<int>(
      'expires_at_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [name, expiresAtMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lock_rows';
  @override
  VerificationContext validateIntegrity(Insertable<LockRowEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('expires_at_ms')) {
      context.handle(
          _expiresAtMsMeta,
          expiresAtMs.isAcceptableOrUnknown(
              data['expires_at_ms']!, _expiresAtMsMeta));
    } else if (isInserting) {
      context.missing(_expiresAtMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  LockRowEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LockRowEntity(
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      expiresAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}expires_at_ms'])!,
    );
  }

  @override
  $LockRowsTable createAlias(String alias) {
    return $LockRowsTable(attachedDatabase, alias);
  }
}

class LockRowEntity extends DataClass implements Insertable<LockRowEntity> {
  final String name;
  final int expiresAtMs;
  const LockRowEntity({required this.name, required this.expiresAtMs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    map['expires_at_ms'] = Variable<int>(expiresAtMs);
    return map;
  }

  LockRowsCompanion toCompanion(bool nullToAbsent) {
    return LockRowsCompanion(
      name: Value(name),
      expiresAtMs: Value(expiresAtMs),
    );
  }

  factory LockRowEntity.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LockRowEntity(
      name: serializer.fromJson<String>(json['name']),
      expiresAtMs: serializer.fromJson<int>(json['expiresAtMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'expiresAtMs': serializer.toJson<int>(expiresAtMs),
    };
  }

  LockRowEntity copyWith({String? name, int? expiresAtMs}) => LockRowEntity(
        name: name ?? this.name,
        expiresAtMs: expiresAtMs ?? this.expiresAtMs,
      );
  LockRowEntity copyWithCompanion(LockRowsCompanion data) {
    return LockRowEntity(
      name: data.name.present ? data.name.value : this.name,
      expiresAtMs:
          data.expiresAtMs.present ? data.expiresAtMs.value : this.expiresAtMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LockRowEntity(')
          ..write('name: $name, ')
          ..write('expiresAtMs: $expiresAtMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(name, expiresAtMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LockRowEntity &&
          other.name == this.name &&
          other.expiresAtMs == this.expiresAtMs);
}

class LockRowsCompanion extends UpdateCompanion<LockRowEntity> {
  final Value<String> name;
  final Value<int> expiresAtMs;
  final Value<int> rowid;
  const LockRowsCompanion({
    this.name = const Value.absent(),
    this.expiresAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LockRowsCompanion.insert({
    required String name,
    required int expiresAtMs,
    this.rowid = const Value.absent(),
  })  : name = Value(name),
        expiresAtMs = Value(expiresAtMs);
  static Insertable<LockRowEntity> custom({
    Expression<String>? name,
    Expression<int>? expiresAtMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (expiresAtMs != null) 'expires_at_ms': expiresAtMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LockRowsCompanion copyWith(
      {Value<String>? name, Value<int>? expiresAtMs, Value<int>? rowid}) {
    return LockRowsCompanion(
      name: name ?? this.name,
      expiresAtMs: expiresAtMs ?? this.expiresAtMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (expiresAtMs.present) {
      map['expires_at_ms'] = Variable<int>(expiresAtMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LockRowsCompanion(')
          ..write('name: $name, ')
          ..write('expiresAtMs: $expiresAtMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DeviceInfosTable deviceInfos = $DeviceInfosTable(this);
  late final $FilesTable files = $FilesTable(this);
  late final $PendingChangesTable pendingChanges = $PendingChangesTable(this);
  late final $ScanStatesTable scanStates = $ScanStatesTable(this);
  late final $ScanHistoriesTable scanHistories = $ScanHistoriesTable(this);
  late final $SyncHistoriesTable syncHistories = $SyncHistoriesTable(this);
  late final $LockRowsTable lockRows = $LockRowsTable(this);
  late final Index idxFilesCategory = Index('idx_files_category',
      'CREATE INDEX idx_files_category ON files (category)');
  late final Index idxFilesSize = Index(
      'idx_files_size', 'CREATE INDEX idx_files_size ON files (size_bytes)');
  late final Index idxFilesSync = Index(
      'idx_files_sync', 'CREATE INDEX idx_files_sync ON files (sync_status)');
  late final Index idxFilesDeviceDeleted = Index('idx_files_device_deleted',
      'CREATE INDEX idx_files_device_deleted ON files (device_uuid, is_deleted)');
  late final Index idxPendingDevice = Index('idx_pending_device',
      'CREATE INDEX idx_pending_device ON pending_changes (device_uuid)');
  late final FilesDao filesDao = FilesDao(this as AppDatabase);
  late final PendingDao pendingDao = PendingDao(this as AppDatabase);
  late final StateDao stateDao = StateDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        deviceInfos,
        files,
        pendingChanges,
        scanStates,
        scanHistories,
        syncHistories,
        lockRows,
        idxFilesCategory,
        idxFilesSize,
        idxFilesSync,
        idxFilesDeviceDeleted,
        idxPendingDevice
      ];
}

typedef $$DeviceInfosTableCreateCompanionBuilder = DeviceInfosCompanion
    Function({
  Value<int> id,
  required String deviceUuid,
  required String platform,
  required String appVersion,
  Value<DateTime?> registeredAt,
  Value<DateTime?> lastApiCheckAt,
  Value<DateTime?> lastSuccessfulSyncAt,
  Value<String> serverRegistrationStatus,
});
typedef $$DeviceInfosTableUpdateCompanionBuilder = DeviceInfosCompanion
    Function({
  Value<int> id,
  Value<String> deviceUuid,
  Value<String> platform,
  Value<String> appVersion,
  Value<DateTime?> registeredAt,
  Value<DateTime?> lastApiCheckAt,
  Value<DateTime?> lastSuccessfulSyncAt,
  Value<String> serverRegistrationStatus,
});

class $$DeviceInfosTableFilterComposer
    extends Composer<_$AppDatabase, $DeviceInfosTable> {
  $$DeviceInfosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get platform => $composableBuilder(
      column: $table.platform, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get appVersion => $composableBuilder(
      column: $table.appVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get registeredAt => $composableBuilder(
      column: $table.registeredAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastApiCheckAt => $composableBuilder(
      column: $table.lastApiCheckAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSuccessfulSyncAt => $composableBuilder(
      column: $table.lastSuccessfulSyncAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serverRegistrationStatus => $composableBuilder(
      column: $table.serverRegistrationStatus,
      builder: (column) => ColumnFilters(column));
}

class $$DeviceInfosTableOrderingComposer
    extends Composer<_$AppDatabase, $DeviceInfosTable> {
  $$DeviceInfosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get platform => $composableBuilder(
      column: $table.platform, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get appVersion => $composableBuilder(
      column: $table.appVersion, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get registeredAt => $composableBuilder(
      column: $table.registeredAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastApiCheckAt => $composableBuilder(
      column: $table.lastApiCheckAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSuccessfulSyncAt => $composableBuilder(
      column: $table.lastSuccessfulSyncAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serverRegistrationStatus => $composableBuilder(
      column: $table.serverRegistrationStatus,
      builder: (column) => ColumnOrderings(column));
}

class $$DeviceInfosTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeviceInfosTable> {
  $$DeviceInfosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => column);

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<String> get appVersion => $composableBuilder(
      column: $table.appVersion, builder: (column) => column);

  GeneratedColumn<DateTime> get registeredAt => $composableBuilder(
      column: $table.registeredAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastApiCheckAt => $composableBuilder(
      column: $table.lastApiCheckAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSuccessfulSyncAt => $composableBuilder(
      column: $table.lastSuccessfulSyncAt, builder: (column) => column);

  GeneratedColumn<String> get serverRegistrationStatus => $composableBuilder(
      column: $table.serverRegistrationStatus, builder: (column) => column);
}

class $$DeviceInfosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DeviceInfosTable,
    DeviceInfoEntity,
    $$DeviceInfosTableFilterComposer,
    $$DeviceInfosTableOrderingComposer,
    $$DeviceInfosTableAnnotationComposer,
    $$DeviceInfosTableCreateCompanionBuilder,
    $$DeviceInfosTableUpdateCompanionBuilder,
    (
      DeviceInfoEntity,
      BaseReferences<_$AppDatabase, $DeviceInfosTable, DeviceInfoEntity>
    ),
    DeviceInfoEntity,
    PrefetchHooks Function()> {
  $$DeviceInfosTableTableManager(_$AppDatabase db, $DeviceInfosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeviceInfosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeviceInfosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeviceInfosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> deviceUuid = const Value.absent(),
            Value<String> platform = const Value.absent(),
            Value<String> appVersion = const Value.absent(),
            Value<DateTime?> registeredAt = const Value.absent(),
            Value<DateTime?> lastApiCheckAt = const Value.absent(),
            Value<DateTime?> lastSuccessfulSyncAt = const Value.absent(),
            Value<String> serverRegistrationStatus = const Value.absent(),
          }) =>
              DeviceInfosCompanion(
            id: id,
            deviceUuid: deviceUuid,
            platform: platform,
            appVersion: appVersion,
            registeredAt: registeredAt,
            lastApiCheckAt: lastApiCheckAt,
            lastSuccessfulSyncAt: lastSuccessfulSyncAt,
            serverRegistrationStatus: serverRegistrationStatus,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String deviceUuid,
            required String platform,
            required String appVersion,
            Value<DateTime?> registeredAt = const Value.absent(),
            Value<DateTime?> lastApiCheckAt = const Value.absent(),
            Value<DateTime?> lastSuccessfulSyncAt = const Value.absent(),
            Value<String> serverRegistrationStatus = const Value.absent(),
          }) =>
              DeviceInfosCompanion.insert(
            id: id,
            deviceUuid: deviceUuid,
            platform: platform,
            appVersion: appVersion,
            registeredAt: registeredAt,
            lastApiCheckAt: lastApiCheckAt,
            lastSuccessfulSyncAt: lastSuccessfulSyncAt,
            serverRegistrationStatus: serverRegistrationStatus,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DeviceInfosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DeviceInfosTable,
    DeviceInfoEntity,
    $$DeviceInfosTableFilterComposer,
    $$DeviceInfosTableOrderingComposer,
    $$DeviceInfosTableAnnotationComposer,
    $$DeviceInfosTableCreateCompanionBuilder,
    $$DeviceInfosTableUpdateCompanionBuilder,
    (
      DeviceInfoEntity,
      BaseReferences<_$AppDatabase, $DeviceInfosTable, DeviceInfoEntity>
    ),
    DeviceInfoEntity,
    PrefetchHooks Function()>;
typedef $$FilesTableCreateCompanionBuilder = FilesCompanion Function({
  required String id,
  required String deviceUuid,
  required String sourceKey,
  required String sourceGroup,
  required String fileName,
  required String extension,
  required int sizeBytes,
  required String category,
  required String contentUri,
  Value<String?> accessiblePath,
  required DateTime modifiedAt,
  required DateTime indexedAt,
  required DateTime updatedAt,
  required String accessSource,
  Value<bool> isAvailable,
  Value<bool> isDeleted,
  Value<String> syncStatus,
  Value<String?> contentFingerprint,
  Value<int> rowid,
});
typedef $$FilesTableUpdateCompanionBuilder = FilesCompanion Function({
  Value<String> id,
  Value<String> deviceUuid,
  Value<String> sourceKey,
  Value<String> sourceGroup,
  Value<String> fileName,
  Value<String> extension,
  Value<int> sizeBytes,
  Value<String> category,
  Value<String> contentUri,
  Value<String?> accessiblePath,
  Value<DateTime> modifiedAt,
  Value<DateTime> indexedAt,
  Value<DateTime> updatedAt,
  Value<String> accessSource,
  Value<bool> isAvailable,
  Value<bool> isDeleted,
  Value<String> syncStatus,
  Value<String?> contentFingerprint,
  Value<int> rowid,
});

class $$FilesTableFilterComposer extends Composer<_$AppDatabase, $FilesTable> {
  $$FilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceKey => $composableBuilder(
      column: $table.sourceKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceGroup => $composableBuilder(
      column: $table.sourceGroup, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fileName => $composableBuilder(
      column: $table.fileName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get extension => $composableBuilder(
      column: $table.extension, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contentUri => $composableBuilder(
      column: $table.contentUri, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accessiblePath => $composableBuilder(
      column: $table.accessiblePath,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get modifiedAt => $composableBuilder(
      column: $table.modifiedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get indexedAt => $composableBuilder(
      column: $table.indexedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accessSource => $composableBuilder(
      column: $table.accessSource, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isAvailable => $composableBuilder(
      column: $table.isAvailable, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDeleted => $composableBuilder(
      column: $table.isDeleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contentFingerprint => $composableBuilder(
      column: $table.contentFingerprint,
      builder: (column) => ColumnFilters(column));
}

class $$FilesTableOrderingComposer
    extends Composer<_$AppDatabase, $FilesTable> {
  $$FilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceKey => $composableBuilder(
      column: $table.sourceKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceGroup => $composableBuilder(
      column: $table.sourceGroup, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fileName => $composableBuilder(
      column: $table.fileName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get extension => $composableBuilder(
      column: $table.extension, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contentUri => $composableBuilder(
      column: $table.contentUri, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accessiblePath => $composableBuilder(
      column: $table.accessiblePath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get modifiedAt => $composableBuilder(
      column: $table.modifiedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get indexedAt => $composableBuilder(
      column: $table.indexedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accessSource => $composableBuilder(
      column: $table.accessSource,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isAvailable => $composableBuilder(
      column: $table.isAvailable, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
      column: $table.isDeleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contentFingerprint => $composableBuilder(
      column: $table.contentFingerprint,
      builder: (column) => ColumnOrderings(column));
}

class $$FilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FilesTable> {
  $$FilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => column);

  GeneratedColumn<String> get sourceKey =>
      $composableBuilder(column: $table.sourceKey, builder: (column) => column);

  GeneratedColumn<String> get sourceGroup => $composableBuilder(
      column: $table.sourceGroup, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get extension =>
      $composableBuilder(column: $table.extension, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get contentUri => $composableBuilder(
      column: $table.contentUri, builder: (column) => column);

  GeneratedColumn<String> get accessiblePath => $composableBuilder(
      column: $table.accessiblePath, builder: (column) => column);

  GeneratedColumn<DateTime> get modifiedAt => $composableBuilder(
      column: $table.modifiedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get indexedAt =>
      $composableBuilder(column: $table.indexedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get accessSource => $composableBuilder(
      column: $table.accessSource, builder: (column) => column);

  GeneratedColumn<bool> get isAvailable => $composableBuilder(
      column: $table.isAvailable, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<String> get contentFingerprint => $composableBuilder(
      column: $table.contentFingerprint, builder: (column) => column);
}

class $$FilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FilesTable,
    FileEntity,
    $$FilesTableFilterComposer,
    $$FilesTableOrderingComposer,
    $$FilesTableAnnotationComposer,
    $$FilesTableCreateCompanionBuilder,
    $$FilesTableUpdateCompanionBuilder,
    (FileEntity, BaseReferences<_$AppDatabase, $FilesTable, FileEntity>),
    FileEntity,
    PrefetchHooks Function()> {
  $$FilesTableTableManager(_$AppDatabase db, $FilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> deviceUuid = const Value.absent(),
            Value<String> sourceKey = const Value.absent(),
            Value<String> sourceGroup = const Value.absent(),
            Value<String> fileName = const Value.absent(),
            Value<String> extension = const Value.absent(),
            Value<int> sizeBytes = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> contentUri = const Value.absent(),
            Value<String?> accessiblePath = const Value.absent(),
            Value<DateTime> modifiedAt = const Value.absent(),
            Value<DateTime> indexedAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String> accessSource = const Value.absent(),
            Value<bool> isAvailable = const Value.absent(),
            Value<bool> isDeleted = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String?> contentFingerprint = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FilesCompanion(
            id: id,
            deviceUuid: deviceUuid,
            sourceKey: sourceKey,
            sourceGroup: sourceGroup,
            fileName: fileName,
            extension: extension,
            sizeBytes: sizeBytes,
            category: category,
            contentUri: contentUri,
            accessiblePath: accessiblePath,
            modifiedAt: modifiedAt,
            indexedAt: indexedAt,
            updatedAt: updatedAt,
            accessSource: accessSource,
            isAvailable: isAvailable,
            isDeleted: isDeleted,
            syncStatus: syncStatus,
            contentFingerprint: contentFingerprint,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String deviceUuid,
            required String sourceKey,
            required String sourceGroup,
            required String fileName,
            required String extension,
            required int sizeBytes,
            required String category,
            required String contentUri,
            Value<String?> accessiblePath = const Value.absent(),
            required DateTime modifiedAt,
            required DateTime indexedAt,
            required DateTime updatedAt,
            required String accessSource,
            Value<bool> isAvailable = const Value.absent(),
            Value<bool> isDeleted = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String?> contentFingerprint = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FilesCompanion.insert(
            id: id,
            deviceUuid: deviceUuid,
            sourceKey: sourceKey,
            sourceGroup: sourceGroup,
            fileName: fileName,
            extension: extension,
            sizeBytes: sizeBytes,
            category: category,
            contentUri: contentUri,
            accessiblePath: accessiblePath,
            modifiedAt: modifiedAt,
            indexedAt: indexedAt,
            updatedAt: updatedAt,
            accessSource: accessSource,
            isAvailable: isAvailable,
            isDeleted: isDeleted,
            syncStatus: syncStatus,
            contentFingerprint: contentFingerprint,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FilesTable,
    FileEntity,
    $$FilesTableFilterComposer,
    $$FilesTableOrderingComposer,
    $$FilesTableAnnotationComposer,
    $$FilesTableCreateCompanionBuilder,
    $$FilesTableUpdateCompanionBuilder,
    (FileEntity, BaseReferences<_$AppDatabase, $FilesTable, FileEntity>),
    FileEntity,
    PrefetchHooks Function()>;
typedef $$PendingChangesTableCreateCompanionBuilder = PendingChangesCompanion
    Function({
  Value<int> id,
  required String fileId,
  required String deviceUuid,
  required String operation,
  required DateTime createdAt,
  Value<int> retryCount,
  Value<String?> lastError,
  Value<int> version,
});
typedef $$PendingChangesTableUpdateCompanionBuilder = PendingChangesCompanion
    Function({
  Value<int> id,
  Value<String> fileId,
  Value<String> deviceUuid,
  Value<String> operation,
  Value<DateTime> createdAt,
  Value<int> retryCount,
  Value<String?> lastError,
  Value<int> version,
});

class $$PendingChangesTableFilterComposer
    extends Composer<_$AppDatabase, $PendingChangesTable> {
  $$PendingChangesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fileId => $composableBuilder(
      column: $table.fileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));
}

class $$PendingChangesTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingChangesTable> {
  $$PendingChangesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fileId => $composableBuilder(
      column: $table.fileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));
}

class $$PendingChangesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingChangesTable> {
  $$PendingChangesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileId =>
      $composableBuilder(column: $table.fileId, builder: (column) => column);

  GeneratedColumn<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);
}

class $$PendingChangesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PendingChangesTable,
    PendingChangeEntity,
    $$PendingChangesTableFilterComposer,
    $$PendingChangesTableOrderingComposer,
    $$PendingChangesTableAnnotationComposer,
    $$PendingChangesTableCreateCompanionBuilder,
    $$PendingChangesTableUpdateCompanionBuilder,
    (
      PendingChangeEntity,
      BaseReferences<_$AppDatabase, $PendingChangesTable, PendingChangeEntity>
    ),
    PendingChangeEntity,
    PrefetchHooks Function()> {
  $$PendingChangesTableTableManager(
      _$AppDatabase db, $PendingChangesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingChangesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingChangesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingChangesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> fileId = const Value.absent(),
            Value<String> deviceUuid = const Value.absent(),
            Value<String> operation = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> retryCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<int> version = const Value.absent(),
          }) =>
              PendingChangesCompanion(
            id: id,
            fileId: fileId,
            deviceUuid: deviceUuid,
            operation: operation,
            createdAt: createdAt,
            retryCount: retryCount,
            lastError: lastError,
            version: version,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String fileId,
            required String deviceUuid,
            required String operation,
            required DateTime createdAt,
            Value<int> retryCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<int> version = const Value.absent(),
          }) =>
              PendingChangesCompanion.insert(
            id: id,
            fileId: fileId,
            deviceUuid: deviceUuid,
            operation: operation,
            createdAt: createdAt,
            retryCount: retryCount,
            lastError: lastError,
            version: version,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PendingChangesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PendingChangesTable,
    PendingChangeEntity,
    $$PendingChangesTableFilterComposer,
    $$PendingChangesTableOrderingComposer,
    $$PendingChangesTableAnnotationComposer,
    $$PendingChangesTableCreateCompanionBuilder,
    $$PendingChangesTableUpdateCompanionBuilder,
    (
      PendingChangeEntity,
      BaseReferences<_$AppDatabase, $PendingChangesTable, PendingChangeEntity>
    ),
    PendingChangeEntity,
    PrefetchHooks Function()>;
typedef $$ScanStatesTableCreateCompanionBuilder = ScanStatesCompanion Function({
  Value<int> id,
  Value<bool> initialScanCompleted,
  Value<DateTime?> lastFullScanAt,
  Value<DateTime?> lastIncrementalScanAt,
  Value<DateTime?> lastReconciliationAt,
  Value<String> scanStatus,
  Value<String> permissionStatus,
  Value<int?> mediaGeneration,
});
typedef $$ScanStatesTableUpdateCompanionBuilder = ScanStatesCompanion Function({
  Value<int> id,
  Value<bool> initialScanCompleted,
  Value<DateTime?> lastFullScanAt,
  Value<DateTime?> lastIncrementalScanAt,
  Value<DateTime?> lastReconciliationAt,
  Value<String> scanStatus,
  Value<String> permissionStatus,
  Value<int?> mediaGeneration,
});

class $$ScanStatesTableFilterComposer
    extends Composer<_$AppDatabase, $ScanStatesTable> {
  $$ScanStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get initialScanCompleted => $composableBuilder(
      column: $table.initialScanCompleted,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastFullScanAt => $composableBuilder(
      column: $table.lastFullScanAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastIncrementalScanAt => $composableBuilder(
      column: $table.lastIncrementalScanAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastReconciliationAt => $composableBuilder(
      column: $table.lastReconciliationAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get scanStatus => $composableBuilder(
      column: $table.scanStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get permissionStatus => $composableBuilder(
      column: $table.permissionStatus,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get mediaGeneration => $composableBuilder(
      column: $table.mediaGeneration,
      builder: (column) => ColumnFilters(column));
}

class $$ScanStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $ScanStatesTable> {
  $$ScanStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get initialScanCompleted => $composableBuilder(
      column: $table.initialScanCompleted,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastFullScanAt => $composableBuilder(
      column: $table.lastFullScanAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastIncrementalScanAt => $composableBuilder(
      column: $table.lastIncrementalScanAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastReconciliationAt => $composableBuilder(
      column: $table.lastReconciliationAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get scanStatus => $composableBuilder(
      column: $table.scanStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get permissionStatus => $composableBuilder(
      column: $table.permissionStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get mediaGeneration => $composableBuilder(
      column: $table.mediaGeneration,
      builder: (column) => ColumnOrderings(column));
}

class $$ScanStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScanStatesTable> {
  $$ScanStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get initialScanCompleted => $composableBuilder(
      column: $table.initialScanCompleted, builder: (column) => column);

  GeneratedColumn<DateTime> get lastFullScanAt => $composableBuilder(
      column: $table.lastFullScanAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastIncrementalScanAt => $composableBuilder(
      column: $table.lastIncrementalScanAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastReconciliationAt => $composableBuilder(
      column: $table.lastReconciliationAt, builder: (column) => column);

  GeneratedColumn<String> get scanStatus => $composableBuilder(
      column: $table.scanStatus, builder: (column) => column);

  GeneratedColumn<String> get permissionStatus => $composableBuilder(
      column: $table.permissionStatus, builder: (column) => column);

  GeneratedColumn<int> get mediaGeneration => $composableBuilder(
      column: $table.mediaGeneration, builder: (column) => column);
}

class $$ScanStatesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ScanStatesTable,
    ScanStateEntity,
    $$ScanStatesTableFilterComposer,
    $$ScanStatesTableOrderingComposer,
    $$ScanStatesTableAnnotationComposer,
    $$ScanStatesTableCreateCompanionBuilder,
    $$ScanStatesTableUpdateCompanionBuilder,
    (
      ScanStateEntity,
      BaseReferences<_$AppDatabase, $ScanStatesTable, ScanStateEntity>
    ),
    ScanStateEntity,
    PrefetchHooks Function()> {
  $$ScanStatesTableTableManager(_$AppDatabase db, $ScanStatesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScanStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScanStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScanStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<bool> initialScanCompleted = const Value.absent(),
            Value<DateTime?> lastFullScanAt = const Value.absent(),
            Value<DateTime?> lastIncrementalScanAt = const Value.absent(),
            Value<DateTime?> lastReconciliationAt = const Value.absent(),
            Value<String> scanStatus = const Value.absent(),
            Value<String> permissionStatus = const Value.absent(),
            Value<int?> mediaGeneration = const Value.absent(),
          }) =>
              ScanStatesCompanion(
            id: id,
            initialScanCompleted: initialScanCompleted,
            lastFullScanAt: lastFullScanAt,
            lastIncrementalScanAt: lastIncrementalScanAt,
            lastReconciliationAt: lastReconciliationAt,
            scanStatus: scanStatus,
            permissionStatus: permissionStatus,
            mediaGeneration: mediaGeneration,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<bool> initialScanCompleted = const Value.absent(),
            Value<DateTime?> lastFullScanAt = const Value.absent(),
            Value<DateTime?> lastIncrementalScanAt = const Value.absent(),
            Value<DateTime?> lastReconciliationAt = const Value.absent(),
            Value<String> scanStatus = const Value.absent(),
            Value<String> permissionStatus = const Value.absent(),
            Value<int?> mediaGeneration = const Value.absent(),
          }) =>
              ScanStatesCompanion.insert(
            id: id,
            initialScanCompleted: initialScanCompleted,
            lastFullScanAt: lastFullScanAt,
            lastIncrementalScanAt: lastIncrementalScanAt,
            lastReconciliationAt: lastReconciliationAt,
            scanStatus: scanStatus,
            permissionStatus: permissionStatus,
            mediaGeneration: mediaGeneration,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ScanStatesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ScanStatesTable,
    ScanStateEntity,
    $$ScanStatesTableFilterComposer,
    $$ScanStatesTableOrderingComposer,
    $$ScanStatesTableAnnotationComposer,
    $$ScanStatesTableCreateCompanionBuilder,
    $$ScanStatesTableUpdateCompanionBuilder,
    (
      ScanStateEntity,
      BaseReferences<_$AppDatabase, $ScanStatesTable, ScanStateEntity>
    ),
    ScanStateEntity,
    PrefetchHooks Function()>;
typedef $$ScanHistoriesTableCreateCompanionBuilder = ScanHistoriesCompanion
    Function({
  Value<int> id,
  required String scanType,
  required int totalFiles,
  required int addedFiles,
  required int updatedFiles,
  required int removedFiles,
  required int scanDurationMs,
  required DateTime scanDate,
});
typedef $$ScanHistoriesTableUpdateCompanionBuilder = ScanHistoriesCompanion
    Function({
  Value<int> id,
  Value<String> scanType,
  Value<int> totalFiles,
  Value<int> addedFiles,
  Value<int> updatedFiles,
  Value<int> removedFiles,
  Value<int> scanDurationMs,
  Value<DateTime> scanDate,
});

class $$ScanHistoriesTableFilterComposer
    extends Composer<_$AppDatabase, $ScanHistoriesTable> {
  $$ScanHistoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get scanType => $composableBuilder(
      column: $table.scanType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalFiles => $composableBuilder(
      column: $table.totalFiles, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get addedFiles => $composableBuilder(
      column: $table.addedFiles, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedFiles => $composableBuilder(
      column: $table.updatedFiles, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get removedFiles => $composableBuilder(
      column: $table.removedFiles, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get scanDurationMs => $composableBuilder(
      column: $table.scanDurationMs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get scanDate => $composableBuilder(
      column: $table.scanDate, builder: (column) => ColumnFilters(column));
}

class $$ScanHistoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ScanHistoriesTable> {
  $$ScanHistoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get scanType => $composableBuilder(
      column: $table.scanType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalFiles => $composableBuilder(
      column: $table.totalFiles, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get addedFiles => $composableBuilder(
      column: $table.addedFiles, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedFiles => $composableBuilder(
      column: $table.updatedFiles,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get removedFiles => $composableBuilder(
      column: $table.removedFiles,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get scanDurationMs => $composableBuilder(
      column: $table.scanDurationMs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get scanDate => $composableBuilder(
      column: $table.scanDate, builder: (column) => ColumnOrderings(column));
}

class $$ScanHistoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScanHistoriesTable> {
  $$ScanHistoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scanType =>
      $composableBuilder(column: $table.scanType, builder: (column) => column);

  GeneratedColumn<int> get totalFiles => $composableBuilder(
      column: $table.totalFiles, builder: (column) => column);

  GeneratedColumn<int> get addedFiles => $composableBuilder(
      column: $table.addedFiles, builder: (column) => column);

  GeneratedColumn<int> get updatedFiles => $composableBuilder(
      column: $table.updatedFiles, builder: (column) => column);

  GeneratedColumn<int> get removedFiles => $composableBuilder(
      column: $table.removedFiles, builder: (column) => column);

  GeneratedColumn<int> get scanDurationMs => $composableBuilder(
      column: $table.scanDurationMs, builder: (column) => column);

  GeneratedColumn<DateTime> get scanDate =>
      $composableBuilder(column: $table.scanDate, builder: (column) => column);
}

class $$ScanHistoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ScanHistoriesTable,
    ScanHistoryEntity,
    $$ScanHistoriesTableFilterComposer,
    $$ScanHistoriesTableOrderingComposer,
    $$ScanHistoriesTableAnnotationComposer,
    $$ScanHistoriesTableCreateCompanionBuilder,
    $$ScanHistoriesTableUpdateCompanionBuilder,
    (
      ScanHistoryEntity,
      BaseReferences<_$AppDatabase, $ScanHistoriesTable, ScanHistoryEntity>
    ),
    ScanHistoryEntity,
    PrefetchHooks Function()> {
  $$ScanHistoriesTableTableManager(_$AppDatabase db, $ScanHistoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScanHistoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScanHistoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScanHistoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> scanType = const Value.absent(),
            Value<int> totalFiles = const Value.absent(),
            Value<int> addedFiles = const Value.absent(),
            Value<int> updatedFiles = const Value.absent(),
            Value<int> removedFiles = const Value.absent(),
            Value<int> scanDurationMs = const Value.absent(),
            Value<DateTime> scanDate = const Value.absent(),
          }) =>
              ScanHistoriesCompanion(
            id: id,
            scanType: scanType,
            totalFiles: totalFiles,
            addedFiles: addedFiles,
            updatedFiles: updatedFiles,
            removedFiles: removedFiles,
            scanDurationMs: scanDurationMs,
            scanDate: scanDate,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String scanType,
            required int totalFiles,
            required int addedFiles,
            required int updatedFiles,
            required int removedFiles,
            required int scanDurationMs,
            required DateTime scanDate,
          }) =>
              ScanHistoriesCompanion.insert(
            id: id,
            scanType: scanType,
            totalFiles: totalFiles,
            addedFiles: addedFiles,
            updatedFiles: updatedFiles,
            removedFiles: removedFiles,
            scanDurationMs: scanDurationMs,
            scanDate: scanDate,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ScanHistoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ScanHistoriesTable,
    ScanHistoryEntity,
    $$ScanHistoriesTableFilterComposer,
    $$ScanHistoriesTableOrderingComposer,
    $$ScanHistoriesTableAnnotationComposer,
    $$ScanHistoriesTableCreateCompanionBuilder,
    $$ScanHistoriesTableUpdateCompanionBuilder,
    (
      ScanHistoryEntity,
      BaseReferences<_$AppDatabase, $ScanHistoriesTable, ScanHistoryEntity>
    ),
    ScanHistoryEntity,
    PrefetchHooks Function()>;
typedef $$SyncHistoriesTableCreateCompanionBuilder = SyncHistoriesCompanion
    Function({
  Value<int> id,
  required String deviceUuid,
  required DateTime syncStartedAt,
  Value<DateTime?> syncCompletedAt,
  Value<int> objectsSent,
  Value<int> objectsAcknowledged,
  required String syncStatus,
  Value<String?> errorMessage,
});
typedef $$SyncHistoriesTableUpdateCompanionBuilder = SyncHistoriesCompanion
    Function({
  Value<int> id,
  Value<String> deviceUuid,
  Value<DateTime> syncStartedAt,
  Value<DateTime?> syncCompletedAt,
  Value<int> objectsSent,
  Value<int> objectsAcknowledged,
  Value<String> syncStatus,
  Value<String?> errorMessage,
});

class $$SyncHistoriesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncHistoriesTable> {
  $$SyncHistoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get syncStartedAt => $composableBuilder(
      column: $table.syncStartedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get syncCompletedAt => $composableBuilder(
      column: $table.syncCompletedAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get objectsSent => $composableBuilder(
      column: $table.objectsSent, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get objectsAcknowledged => $composableBuilder(
      column: $table.objectsAcknowledged,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get errorMessage => $composableBuilder(
      column: $table.errorMessage, builder: (column) => ColumnFilters(column));
}

class $$SyncHistoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncHistoriesTable> {
  $$SyncHistoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get syncStartedAt => $composableBuilder(
      column: $table.syncStartedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get syncCompletedAt => $composableBuilder(
      column: $table.syncCompletedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get objectsSent => $composableBuilder(
      column: $table.objectsSent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get objectsAcknowledged => $composableBuilder(
      column: $table.objectsAcknowledged,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get errorMessage => $composableBuilder(
      column: $table.errorMessage,
      builder: (column) => ColumnOrderings(column));
}

class $$SyncHistoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncHistoriesTable> {
  $$SyncHistoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => column);

  GeneratedColumn<DateTime> get syncStartedAt => $composableBuilder(
      column: $table.syncStartedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncCompletedAt => $composableBuilder(
      column: $table.syncCompletedAt, builder: (column) => column);

  GeneratedColumn<int> get objectsSent => $composableBuilder(
      column: $table.objectsSent, builder: (column) => column);

  GeneratedColumn<int> get objectsAcknowledged => $composableBuilder(
      column: $table.objectsAcknowledged, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<String> get errorMessage => $composableBuilder(
      column: $table.errorMessage, builder: (column) => column);
}

class $$SyncHistoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncHistoriesTable,
    SyncHistoryEntity,
    $$SyncHistoriesTableFilterComposer,
    $$SyncHistoriesTableOrderingComposer,
    $$SyncHistoriesTableAnnotationComposer,
    $$SyncHistoriesTableCreateCompanionBuilder,
    $$SyncHistoriesTableUpdateCompanionBuilder,
    (
      SyncHistoryEntity,
      BaseReferences<_$AppDatabase, $SyncHistoriesTable, SyncHistoryEntity>
    ),
    SyncHistoryEntity,
    PrefetchHooks Function()> {
  $$SyncHistoriesTableTableManager(_$AppDatabase db, $SyncHistoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncHistoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncHistoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncHistoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> deviceUuid = const Value.absent(),
            Value<DateTime> syncStartedAt = const Value.absent(),
            Value<DateTime?> syncCompletedAt = const Value.absent(),
            Value<int> objectsSent = const Value.absent(),
            Value<int> objectsAcknowledged = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String?> errorMessage = const Value.absent(),
          }) =>
              SyncHistoriesCompanion(
            id: id,
            deviceUuid: deviceUuid,
            syncStartedAt: syncStartedAt,
            syncCompletedAt: syncCompletedAt,
            objectsSent: objectsSent,
            objectsAcknowledged: objectsAcknowledged,
            syncStatus: syncStatus,
            errorMessage: errorMessage,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String deviceUuid,
            required DateTime syncStartedAt,
            Value<DateTime?> syncCompletedAt = const Value.absent(),
            Value<int> objectsSent = const Value.absent(),
            Value<int> objectsAcknowledged = const Value.absent(),
            required String syncStatus,
            Value<String?> errorMessage = const Value.absent(),
          }) =>
              SyncHistoriesCompanion.insert(
            id: id,
            deviceUuid: deviceUuid,
            syncStartedAt: syncStartedAt,
            syncCompletedAt: syncCompletedAt,
            objectsSent: objectsSent,
            objectsAcknowledged: objectsAcknowledged,
            syncStatus: syncStatus,
            errorMessage: errorMessage,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncHistoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncHistoriesTable,
    SyncHistoryEntity,
    $$SyncHistoriesTableFilterComposer,
    $$SyncHistoriesTableOrderingComposer,
    $$SyncHistoriesTableAnnotationComposer,
    $$SyncHistoriesTableCreateCompanionBuilder,
    $$SyncHistoriesTableUpdateCompanionBuilder,
    (
      SyncHistoryEntity,
      BaseReferences<_$AppDatabase, $SyncHistoriesTable, SyncHistoryEntity>
    ),
    SyncHistoryEntity,
    PrefetchHooks Function()>;
typedef $$LockRowsTableCreateCompanionBuilder = LockRowsCompanion Function({
  required String name,
  required int expiresAtMs,
  Value<int> rowid,
});
typedef $$LockRowsTableUpdateCompanionBuilder = LockRowsCompanion Function({
  Value<String> name,
  Value<int> expiresAtMs,
  Value<int> rowid,
});

class $$LockRowsTableFilterComposer
    extends Composer<_$AppDatabase, $LockRowsTable> {
  $$LockRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get expiresAtMs => $composableBuilder(
      column: $table.expiresAtMs, builder: (column) => ColumnFilters(column));
}

class $$LockRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $LockRowsTable> {
  $$LockRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get expiresAtMs => $composableBuilder(
      column: $table.expiresAtMs, builder: (column) => ColumnOrderings(column));
}

class $$LockRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LockRowsTable> {
  $$LockRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get expiresAtMs => $composableBuilder(
      column: $table.expiresAtMs, builder: (column) => column);
}

class $$LockRowsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LockRowsTable,
    LockRowEntity,
    $$LockRowsTableFilterComposer,
    $$LockRowsTableOrderingComposer,
    $$LockRowsTableAnnotationComposer,
    $$LockRowsTableCreateCompanionBuilder,
    $$LockRowsTableUpdateCompanionBuilder,
    (
      LockRowEntity,
      BaseReferences<_$AppDatabase, $LockRowsTable, LockRowEntity>
    ),
    LockRowEntity,
    PrefetchHooks Function()> {
  $$LockRowsTableTableManager(_$AppDatabase db, $LockRowsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LockRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LockRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LockRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> name = const Value.absent(),
            Value<int> expiresAtMs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LockRowsCompanion(
            name: name,
            expiresAtMs: expiresAtMs,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String name,
            required int expiresAtMs,
            Value<int> rowid = const Value.absent(),
          }) =>
              LockRowsCompanion.insert(
            name: name,
            expiresAtMs: expiresAtMs,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LockRowsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LockRowsTable,
    LockRowEntity,
    $$LockRowsTableFilterComposer,
    $$LockRowsTableOrderingComposer,
    $$LockRowsTableAnnotationComposer,
    $$LockRowsTableCreateCompanionBuilder,
    $$LockRowsTableUpdateCompanionBuilder,
    (
      LockRowEntity,
      BaseReferences<_$AppDatabase, $LockRowsTable, LockRowEntity>
    ),
    LockRowEntity,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DeviceInfosTableTableManager get deviceInfos =>
      $$DeviceInfosTableTableManager(_db, _db.deviceInfos);
  $$FilesTableTableManager get files =>
      $$FilesTableTableManager(_db, _db.files);
  $$PendingChangesTableTableManager get pendingChanges =>
      $$PendingChangesTableTableManager(_db, _db.pendingChanges);
  $$ScanStatesTableTableManager get scanStates =>
      $$ScanStatesTableTableManager(_db, _db.scanStates);
  $$ScanHistoriesTableTableManager get scanHistories =>
      $$ScanHistoriesTableTableManager(_db, _db.scanHistories);
  $$SyncHistoriesTableTableManager get syncHistories =>
      $$SyncHistoriesTableTableManager(_db, _db.syncHistories);
  $$LockRowsTableTableManager get lockRows =>
      $$LockRowsTableTableManager(_db, _db.lockRows);
}
