// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, CategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<double> sortOrder = GeneratedColumn<double>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    name,
    colorValue,
    iconKey,
    sortOrder,
    weight,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_iconKeyMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sort_order'],
      )!,
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class CategoryRow extends DataClass implements Insertable<CategoryRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String name;
  final int colorValue;
  final String iconKey;
  final double sortOrder;
  final double weight;
  const CategoryRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.name,
    required this.colorValue,
    required this.iconKey,
    required this.sortOrder,
    required this.weight,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['name'] = Variable<String>(name);
    map['color_value'] = Variable<int>(colorValue);
    map['icon_key'] = Variable<String>(iconKey);
    map['sort_order'] = Variable<double>(sortOrder);
    map['weight'] = Variable<double>(weight);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      name: Value(name),
      colorValue: Value(colorValue),
      iconKey: Value(iconKey),
      sortOrder: Value(sortOrder),
      weight: Value(weight),
    );
  }

  factory CategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      name: serializer.fromJson<String>(json['name']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      sortOrder: serializer.fromJson<double>(json['sortOrder']),
      weight: serializer.fromJson<double>(json['weight']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'name': serializer.toJson<String>(name),
      'colorValue': serializer.toJson<int>(colorValue),
      'iconKey': serializer.toJson<String>(iconKey),
      'sortOrder': serializer.toJson<double>(sortOrder),
      'weight': serializer.toJson<double>(weight),
    };
  }

  CategoryRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? name,
    int? colorValue,
    String? iconKey,
    double? sortOrder,
    double? weight,
  }) => CategoryRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    name: name ?? this.name,
    colorValue: colorValue ?? this.colorValue,
    iconKey: iconKey ?? this.iconKey,
    sortOrder: sortOrder ?? this.sortOrder,
    weight: weight ?? this.weight,
  );
  CategoryRow copyWithCompanion(CategoriesCompanion data) {
    return CategoryRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      name: data.name.present ? data.name.value : this.name,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      weight: data.weight.present ? data.weight.value : this.weight,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('iconKey: $iconKey, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('weight: $weight')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    name,
    colorValue,
    iconKey,
    sortOrder,
    weight,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.name == this.name &&
          other.colorValue == this.colorValue &&
          other.iconKey == this.iconKey &&
          other.sortOrder == this.sortOrder &&
          other.weight == this.weight);
}

class CategoriesCompanion extends UpdateCompanion<CategoryRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> name;
  final Value<int> colorValue;
  final Value<String> iconKey;
  final Value<double> sortOrder;
  final Value<double> weight;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.name = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.weight = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String name,
    required int colorValue,
    required String iconKey,
    this.sortOrder = const Value.absent(),
    this.weight = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       name = Value(name),
       colorValue = Value(colorValue),
       iconKey = Value(iconKey);
  static Insertable<CategoryRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? name,
    Expression<int>? colorValue,
    Expression<String>? iconKey,
    Expression<double>? sortOrder,
    Expression<double>? weight,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (name != null) 'name': name,
      if (colorValue != null) 'color_value': colorValue,
      if (iconKey != null) 'icon_key': iconKey,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (weight != null) 'weight': weight,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? name,
    Value<int>? colorValue,
    Value<String>? iconKey,
    Value<double>? sortOrder,
    Value<double>? weight,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      iconKey: iconKey ?? this.iconKey,
      sortOrder: sortOrder ?? this.sortOrder,
      weight: weight ?? this.weight,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<double>(sortOrder.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('iconKey: $iconKey, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('weight: $weight, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HabitsTable extends Habits with TableInfo<$HabitsTable, HabitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id) ON DELETE SET NULL',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> tags =
      GeneratedColumn<String>(
        'tags',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($HabitsTable.$convertertags);
  @override
  late final GeneratedColumnWithTypeConverter<TrackingMode, String>
  trackingMode = GeneratedColumn<String>(
    'tracking_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('checkbox'),
  ).withConverter<TrackingMode>($HabitsTable.$convertertrackingMode);
  @override
  late final GeneratedColumnWithTypeConverter<GoalDirection, String>
  goalDirection = GeneratedColumn<String>(
    'goal_direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('atLeast'),
  ).withConverter<GoalDirection>($HabitsTable.$convertergoalDirection);
  static const VerificationMeta _targetValueMeta = const VerificationMeta(
    'targetValue',
  );
  @override
  late final GeneratedColumn<double> targetValue = GeneratedColumn<double>(
    'target_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<double>, String>
  quickIncrements = GeneratedColumn<String>(
    'quick_increments',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[1.0]'),
  ).withConverter<List<double>>($HabitsTable.$converterquickIncrements);
  static const VerificationMeta _scheduleVersionsJsonMeta =
      const VerificationMeta('scheduleVersionsJson');
  @override
  late final GeneratedColumn<String> scheduleVersionsJson =
      GeneratedColumn<String>(
        'schedule_versions_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pausedFromMeta = const VerificationMeta(
    'pausedFrom',
  );
  @override
  late final GeneratedColumn<String> pausedFrom = GeneratedColumn<String>(
    'paused_from',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pausedUntilMeta = const VerificationMeta(
    'pausedUntil',
  );
  @override
  late final GeneratedColumn<String> pausedUntil = GeneratedColumn<String>(
    'paused_until',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _remindersJsonMeta = const VerificationMeta(
    'remindersJson',
  );
  @override
  late final GeneratedColumn<String> remindersJson = GeneratedColumn<String>(
    'reminders_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _streakRuleOverrideJsonMeta =
      const VerificationMeta('streakRuleOverrideJson');
  @override
  late final GeneratedColumn<String> streakRuleOverrideJson =
      GeneratedColumn<String>(
        'streak_rule_override_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<double> sortOrder = GeneratedColumn<double>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _checklistItemsJsonMeta =
      const VerificationMeta('checklistItemsJson');
  @override
  late final GeneratedColumn<String> checklistItemsJson =
      GeneratedColumn<String>(
        'checklist_items_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _choiceOptionsJsonMeta = const VerificationMeta(
    'choiceOptionsJson',
  );
  @override
  late final GeneratedColumn<String> choiceOptionsJson =
      GeneratedColumn<String>(
        'choice_options_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ratingScaleMeta = const VerificationMeta(
    'ratingScale',
  );
  @override
  late final GeneratedColumn<int> ratingScale = GeneratedColumn<int>(
    'rating_scale',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _measurementRangeJsonMeta =
      const VerificationMeta('measurementRangeJson');
  @override
  late final GeneratedColumn<String> measurementRangeJson =
      GeneratedColumn<String>(
        'measurement_range_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _monthlyGoalDaysMeta = const VerificationMeta(
    'monthlyGoalDays',
  );
  @override
  late final GeneratedColumn<int> monthlyGoalDays = GeneratedColumn<int>(
    'monthly_goal_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _minimumVersionJsonMeta =
      const VerificationMeta('minimumVersionJson');
  @override
  late final GeneratedColumn<String> minimumVersionJson =
      GeneratedColumn<String>(
        'minimum_version_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _cueMeta = const VerificationMeta('cue');
  @override
  late final GeneratedColumn<String> cue = GeneratedColumn<String>(
    'cue',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _followOnHabitIdMeta = const VerificationMeta(
    'followOnHabitId',
  );
  @override
  late final GeneratedColumn<String> followOnHabitId = GeneratedColumn<String>(
    'follow_on_habit_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedSourcesJsonMeta = const VerificationMeta(
    'linkedSourcesJson',
  );
  @override
  late final GeneratedColumn<String> linkedSourcesJson =
      GeneratedColumn<String>(
        'linked_sources_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    name,
    description,
    iconKey,
    colorValue,
    categoryId,
    tags,
    trackingMode,
    goalDirection,
    targetValue,
    unit,
    quickIncrements,
    scheduleVersionsJson,
    startDate,
    endDate,
    pausedFrom,
    pausedUntil,
    isArchived,
    remindersJson,
    streakRuleOverrideJson,
    sortOrder,
    checklistItemsJson,
    choiceOptionsJson,
    ratingScale,
    measurementRangeJson,
    monthlyGoalDays,
    minimumVersionJson,
    cue,
    followOnHabitId,
    linkedSourcesJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habits';
  @override
  VerificationContext validateIntegrity(
    Insertable<HabitRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_iconKeyMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('target_value')) {
      context.handle(
        _targetValueMeta,
        targetValue.isAcceptableOrUnknown(
          data['target_value']!,
          _targetValueMeta,
        ),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('schedule_versions_json')) {
      context.handle(
        _scheduleVersionsJsonMeta,
        scheduleVersionsJson.isAcceptableOrUnknown(
          data['schedule_versions_json']!,
          _scheduleVersionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('paused_from')) {
      context.handle(
        _pausedFromMeta,
        pausedFrom.isAcceptableOrUnknown(data['paused_from']!, _pausedFromMeta),
      );
    }
    if (data.containsKey('paused_until')) {
      context.handle(
        _pausedUntilMeta,
        pausedUntil.isAcceptableOrUnknown(
          data['paused_until']!,
          _pausedUntilMeta,
        ),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('reminders_json')) {
      context.handle(
        _remindersJsonMeta,
        remindersJson.isAcceptableOrUnknown(
          data['reminders_json']!,
          _remindersJsonMeta,
        ),
      );
    }
    if (data.containsKey('streak_rule_override_json')) {
      context.handle(
        _streakRuleOverrideJsonMeta,
        streakRuleOverrideJson.isAcceptableOrUnknown(
          data['streak_rule_override_json']!,
          _streakRuleOverrideJsonMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('checklist_items_json')) {
      context.handle(
        _checklistItemsJsonMeta,
        checklistItemsJson.isAcceptableOrUnknown(
          data['checklist_items_json']!,
          _checklistItemsJsonMeta,
        ),
      );
    }
    if (data.containsKey('choice_options_json')) {
      context.handle(
        _choiceOptionsJsonMeta,
        choiceOptionsJson.isAcceptableOrUnknown(
          data['choice_options_json']!,
          _choiceOptionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('rating_scale')) {
      context.handle(
        _ratingScaleMeta,
        ratingScale.isAcceptableOrUnknown(
          data['rating_scale']!,
          _ratingScaleMeta,
        ),
      );
    }
    if (data.containsKey('measurement_range_json')) {
      context.handle(
        _measurementRangeJsonMeta,
        measurementRangeJson.isAcceptableOrUnknown(
          data['measurement_range_json']!,
          _measurementRangeJsonMeta,
        ),
      );
    }
    if (data.containsKey('monthly_goal_days')) {
      context.handle(
        _monthlyGoalDaysMeta,
        monthlyGoalDays.isAcceptableOrUnknown(
          data['monthly_goal_days']!,
          _monthlyGoalDaysMeta,
        ),
      );
    }
    if (data.containsKey('minimum_version_json')) {
      context.handle(
        _minimumVersionJsonMeta,
        minimumVersionJson.isAcceptableOrUnknown(
          data['minimum_version_json']!,
          _minimumVersionJsonMeta,
        ),
      );
    }
    if (data.containsKey('cue')) {
      context.handle(
        _cueMeta,
        cue.isAcceptableOrUnknown(data['cue']!, _cueMeta),
      );
    }
    if (data.containsKey('follow_on_habit_id')) {
      context.handle(
        _followOnHabitIdMeta,
        followOnHabitId.isAcceptableOrUnknown(
          data['follow_on_habit_id']!,
          _followOnHabitIdMeta,
        ),
      );
    }
    if (data.containsKey('linked_sources_json')) {
      context.handle(
        _linkedSourcesJsonMeta,
        linkedSourcesJson.isAcceptableOrUnknown(
          data['linked_sources_json']!,
          _linkedSourcesJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HabitRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HabitRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      tags: $HabitsTable.$convertertags.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tags'],
        )!,
      ),
      trackingMode: $HabitsTable.$convertertrackingMode.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tracking_mode'],
        )!,
      ),
      goalDirection: $HabitsTable.$convertergoalDirection.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}goal_direction'],
        )!,
      ),
      targetValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_value'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      ),
      quickIncrements: $HabitsTable.$converterquickIncrements.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}quick_increments'],
        )!,
      ),
      scheduleVersionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_versions_json'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      ),
      pausedFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paused_from'],
      ),
      pausedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paused_until'],
      ),
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      remindersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminders_json'],
      )!,
      streakRuleOverrideJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}streak_rule_override_json'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sort_order'],
      )!,
      checklistItemsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checklist_items_json'],
      ),
      choiceOptionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}choice_options_json'],
      ),
      ratingScale: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating_scale'],
      )!,
      measurementRangeJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurement_range_json'],
      ),
      monthlyGoalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monthly_goal_days'],
      ),
      minimumVersionJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}minimum_version_json'],
      ),
      cue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cue'],
      ),
      followOnHabitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}follow_on_habit_id'],
      ),
      linkedSourcesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_sources_json'],
      ),
    );
  }

  @override
  $HabitsTable createAlias(String alias) {
    return $HabitsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $convertertags =
      const StringListConverter();
  static JsonTypeConverter2<TrackingMode, String, String>
  $convertertrackingMode = const EnumNameConverter<TrackingMode>(
    TrackingMode.values,
  );
  static JsonTypeConverter2<GoalDirection, String, String>
  $convertergoalDirection = const EnumNameConverter<GoalDirection>(
    GoalDirection.values,
  );
  static TypeConverter<List<double>, String> $converterquickIncrements =
      const DoubleListConverter();
}

class HabitRow extends DataClass implements Insertable<HabitRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String name;
  final String? description;
  final String iconKey;
  final int colorValue;
  final String? categoryId;
  final List<String> tags;
  final TrackingMode trackingMode;
  final GoalDirection goalDirection;
  final double targetValue;
  final String? unit;
  final List<double> quickIncrements;

  /// JSON list of schedule versions:
  /// `{effectiveFrom, kind, weekdaysMask, timesPerWeek, timesPerMonth, everyNDays}`.
  final String scheduleVersionsJson;
  final String startDate;
  final String? endDate;
  final String? pausedFrom;
  final String? pausedUntil;
  final bool isArchived;

  /// JSON list of `{id, minutesSinceMidnight, daysMask?, smart, enabled}`.
  final String remindersJson;

  /// Optional JSON override for streak rules.
  final String? streakRuleOverrideJson;
  final double sortOrder;
  final String? checklistItemsJson;
  final String? choiceOptionsJson;
  final int ratingScale;
  final String? measurementRangeJson;
  final int? monthlyGoalDays;
  final String? minimumVersionJson;
  final String? cue;
  final String? followOnHabitId;
  final String? linkedSourcesJson;
  const HabitRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.name,
    this.description,
    required this.iconKey,
    required this.colorValue,
    this.categoryId,
    required this.tags,
    required this.trackingMode,
    required this.goalDirection,
    required this.targetValue,
    this.unit,
    required this.quickIncrements,
    required this.scheduleVersionsJson,
    required this.startDate,
    this.endDate,
    this.pausedFrom,
    this.pausedUntil,
    required this.isArchived,
    required this.remindersJson,
    this.streakRuleOverrideJson,
    required this.sortOrder,
    this.checklistItemsJson,
    this.choiceOptionsJson,
    required this.ratingScale,
    this.measurementRangeJson,
    this.monthlyGoalDays,
    this.minimumVersionJson,
    this.cue,
    this.followOnHabitId,
    this.linkedSourcesJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['icon_key'] = Variable<String>(iconKey);
    map['color_value'] = Variable<int>(colorValue);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    {
      map['tags'] = Variable<String>($HabitsTable.$convertertags.toSql(tags));
    }
    {
      map['tracking_mode'] = Variable<String>(
        $HabitsTable.$convertertrackingMode.toSql(trackingMode),
      );
    }
    {
      map['goal_direction'] = Variable<String>(
        $HabitsTable.$convertergoalDirection.toSql(goalDirection),
      );
    }
    map['target_value'] = Variable<double>(targetValue);
    if (!nullToAbsent || unit != null) {
      map['unit'] = Variable<String>(unit);
    }
    {
      map['quick_increments'] = Variable<String>(
        $HabitsTable.$converterquickIncrements.toSql(quickIncrements),
      );
    }
    map['schedule_versions_json'] = Variable<String>(scheduleVersionsJson);
    map['start_date'] = Variable<String>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<String>(endDate);
    }
    if (!nullToAbsent || pausedFrom != null) {
      map['paused_from'] = Variable<String>(pausedFrom);
    }
    if (!nullToAbsent || pausedUntil != null) {
      map['paused_until'] = Variable<String>(pausedUntil);
    }
    map['is_archived'] = Variable<bool>(isArchived);
    map['reminders_json'] = Variable<String>(remindersJson);
    if (!nullToAbsent || streakRuleOverrideJson != null) {
      map['streak_rule_override_json'] = Variable<String>(
        streakRuleOverrideJson,
      );
    }
    map['sort_order'] = Variable<double>(sortOrder);
    if (!nullToAbsent || checklistItemsJson != null) {
      map['checklist_items_json'] = Variable<String>(checklistItemsJson);
    }
    if (!nullToAbsent || choiceOptionsJson != null) {
      map['choice_options_json'] = Variable<String>(choiceOptionsJson);
    }
    map['rating_scale'] = Variable<int>(ratingScale);
    if (!nullToAbsent || measurementRangeJson != null) {
      map['measurement_range_json'] = Variable<String>(measurementRangeJson);
    }
    if (!nullToAbsent || monthlyGoalDays != null) {
      map['monthly_goal_days'] = Variable<int>(monthlyGoalDays);
    }
    if (!nullToAbsent || minimumVersionJson != null) {
      map['minimum_version_json'] = Variable<String>(minimumVersionJson);
    }
    if (!nullToAbsent || cue != null) {
      map['cue'] = Variable<String>(cue);
    }
    if (!nullToAbsent || followOnHabitId != null) {
      map['follow_on_habit_id'] = Variable<String>(followOnHabitId);
    }
    if (!nullToAbsent || linkedSourcesJson != null) {
      map['linked_sources_json'] = Variable<String>(linkedSourcesJson);
    }
    return map;
  }

  HabitsCompanion toCompanion(bool nullToAbsent) {
    return HabitsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      iconKey: Value(iconKey),
      colorValue: Value(colorValue),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      tags: Value(tags),
      trackingMode: Value(trackingMode),
      goalDirection: Value(goalDirection),
      targetValue: Value(targetValue),
      unit: unit == null && nullToAbsent ? const Value.absent() : Value(unit),
      quickIncrements: Value(quickIncrements),
      scheduleVersionsJson: Value(scheduleVersionsJson),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      pausedFrom: pausedFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedFrom),
      pausedUntil: pausedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedUntil),
      isArchived: Value(isArchived),
      remindersJson: Value(remindersJson),
      streakRuleOverrideJson: streakRuleOverrideJson == null && nullToAbsent
          ? const Value.absent()
          : Value(streakRuleOverrideJson),
      sortOrder: Value(sortOrder),
      checklistItemsJson: checklistItemsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(checklistItemsJson),
      choiceOptionsJson: choiceOptionsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(choiceOptionsJson),
      ratingScale: Value(ratingScale),
      measurementRangeJson: measurementRangeJson == null && nullToAbsent
          ? const Value.absent()
          : Value(measurementRangeJson),
      monthlyGoalDays: monthlyGoalDays == null && nullToAbsent
          ? const Value.absent()
          : Value(monthlyGoalDays),
      minimumVersionJson: minimumVersionJson == null && nullToAbsent
          ? const Value.absent()
          : Value(minimumVersionJson),
      cue: cue == null && nullToAbsent ? const Value.absent() : Value(cue),
      followOnHabitId: followOnHabitId == null && nullToAbsent
          ? const Value.absent()
          : Value(followOnHabitId),
      linkedSourcesJson: linkedSourcesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedSourcesJson),
    );
  }

  factory HabitRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HabitRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      tags: serializer.fromJson<List<String>>(json['tags']),
      trackingMode: $HabitsTable.$convertertrackingMode.fromJson(
        serializer.fromJson<String>(json['trackingMode']),
      ),
      goalDirection: $HabitsTable.$convertergoalDirection.fromJson(
        serializer.fromJson<String>(json['goalDirection']),
      ),
      targetValue: serializer.fromJson<double>(json['targetValue']),
      unit: serializer.fromJson<String?>(json['unit']),
      quickIncrements: serializer.fromJson<List<double>>(
        json['quickIncrements'],
      ),
      scheduleVersionsJson: serializer.fromJson<String>(
        json['scheduleVersionsJson'],
      ),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String?>(json['endDate']),
      pausedFrom: serializer.fromJson<String?>(json['pausedFrom']),
      pausedUntil: serializer.fromJson<String?>(json['pausedUntil']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      remindersJson: serializer.fromJson<String>(json['remindersJson']),
      streakRuleOverrideJson: serializer.fromJson<String?>(
        json['streakRuleOverrideJson'],
      ),
      sortOrder: serializer.fromJson<double>(json['sortOrder']),
      checklistItemsJson: serializer.fromJson<String?>(
        json['checklistItemsJson'],
      ),
      choiceOptionsJson: serializer.fromJson<String?>(
        json['choiceOptionsJson'],
      ),
      ratingScale: serializer.fromJson<int>(json['ratingScale']),
      measurementRangeJson: serializer.fromJson<String?>(
        json['measurementRangeJson'],
      ),
      monthlyGoalDays: serializer.fromJson<int?>(json['monthlyGoalDays']),
      minimumVersionJson: serializer.fromJson<String?>(
        json['minimumVersionJson'],
      ),
      cue: serializer.fromJson<String?>(json['cue']),
      followOnHabitId: serializer.fromJson<String?>(json['followOnHabitId']),
      linkedSourcesJson: serializer.fromJson<String?>(
        json['linkedSourcesJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'iconKey': serializer.toJson<String>(iconKey),
      'colorValue': serializer.toJson<int>(colorValue),
      'categoryId': serializer.toJson<String?>(categoryId),
      'tags': serializer.toJson<List<String>>(tags),
      'trackingMode': serializer.toJson<String>(
        $HabitsTable.$convertertrackingMode.toJson(trackingMode),
      ),
      'goalDirection': serializer.toJson<String>(
        $HabitsTable.$convertergoalDirection.toJson(goalDirection),
      ),
      'targetValue': serializer.toJson<double>(targetValue),
      'unit': serializer.toJson<String?>(unit),
      'quickIncrements': serializer.toJson<List<double>>(quickIncrements),
      'scheduleVersionsJson': serializer.toJson<String>(scheduleVersionsJson),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String?>(endDate),
      'pausedFrom': serializer.toJson<String?>(pausedFrom),
      'pausedUntil': serializer.toJson<String?>(pausedUntil),
      'isArchived': serializer.toJson<bool>(isArchived),
      'remindersJson': serializer.toJson<String>(remindersJson),
      'streakRuleOverrideJson': serializer.toJson<String?>(
        streakRuleOverrideJson,
      ),
      'sortOrder': serializer.toJson<double>(sortOrder),
      'checklistItemsJson': serializer.toJson<String?>(checklistItemsJson),
      'choiceOptionsJson': serializer.toJson<String?>(choiceOptionsJson),
      'ratingScale': serializer.toJson<int>(ratingScale),
      'measurementRangeJson': serializer.toJson<String?>(measurementRangeJson),
      'monthlyGoalDays': serializer.toJson<int?>(monthlyGoalDays),
      'minimumVersionJson': serializer.toJson<String?>(minimumVersionJson),
      'cue': serializer.toJson<String?>(cue),
      'followOnHabitId': serializer.toJson<String?>(followOnHabitId),
      'linkedSourcesJson': serializer.toJson<String?>(linkedSourcesJson),
    };
  }

  HabitRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? name,
    Value<String?> description = const Value.absent(),
    String? iconKey,
    int? colorValue,
    Value<String?> categoryId = const Value.absent(),
    List<String>? tags,
    TrackingMode? trackingMode,
    GoalDirection? goalDirection,
    double? targetValue,
    Value<String?> unit = const Value.absent(),
    List<double>? quickIncrements,
    String? scheduleVersionsJson,
    String? startDate,
    Value<String?> endDate = const Value.absent(),
    Value<String?> pausedFrom = const Value.absent(),
    Value<String?> pausedUntil = const Value.absent(),
    bool? isArchived,
    String? remindersJson,
    Value<String?> streakRuleOverrideJson = const Value.absent(),
    double? sortOrder,
    Value<String?> checklistItemsJson = const Value.absent(),
    Value<String?> choiceOptionsJson = const Value.absent(),
    int? ratingScale,
    Value<String?> measurementRangeJson = const Value.absent(),
    Value<int?> monthlyGoalDays = const Value.absent(),
    Value<String?> minimumVersionJson = const Value.absent(),
    Value<String?> cue = const Value.absent(),
    Value<String?> followOnHabitId = const Value.absent(),
    Value<String?> linkedSourcesJson = const Value.absent(),
  }) => HabitRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    iconKey: iconKey ?? this.iconKey,
    colorValue: colorValue ?? this.colorValue,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    tags: tags ?? this.tags,
    trackingMode: trackingMode ?? this.trackingMode,
    goalDirection: goalDirection ?? this.goalDirection,
    targetValue: targetValue ?? this.targetValue,
    unit: unit.present ? unit.value : this.unit,
    quickIncrements: quickIncrements ?? this.quickIncrements,
    scheduleVersionsJson: scheduleVersionsJson ?? this.scheduleVersionsJson,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    pausedFrom: pausedFrom.present ? pausedFrom.value : this.pausedFrom,
    pausedUntil: pausedUntil.present ? pausedUntil.value : this.pausedUntil,
    isArchived: isArchived ?? this.isArchived,
    remindersJson: remindersJson ?? this.remindersJson,
    streakRuleOverrideJson: streakRuleOverrideJson.present
        ? streakRuleOverrideJson.value
        : this.streakRuleOverrideJson,
    sortOrder: sortOrder ?? this.sortOrder,
    checklistItemsJson: checklistItemsJson.present
        ? checklistItemsJson.value
        : this.checklistItemsJson,
    choiceOptionsJson: choiceOptionsJson.present
        ? choiceOptionsJson.value
        : this.choiceOptionsJson,
    ratingScale: ratingScale ?? this.ratingScale,
    measurementRangeJson: measurementRangeJson.present
        ? measurementRangeJson.value
        : this.measurementRangeJson,
    monthlyGoalDays: monthlyGoalDays.present
        ? monthlyGoalDays.value
        : this.monthlyGoalDays,
    minimumVersionJson: minimumVersionJson.present
        ? minimumVersionJson.value
        : this.minimumVersionJson,
    cue: cue.present ? cue.value : this.cue,
    followOnHabitId: followOnHabitId.present
        ? followOnHabitId.value
        : this.followOnHabitId,
    linkedSourcesJson: linkedSourcesJson.present
        ? linkedSourcesJson.value
        : this.linkedSourcesJson,
  );
  HabitRow copyWithCompanion(HabitsCompanion data) {
    return HabitRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      tags: data.tags.present ? data.tags.value : this.tags,
      trackingMode: data.trackingMode.present
          ? data.trackingMode.value
          : this.trackingMode,
      goalDirection: data.goalDirection.present
          ? data.goalDirection.value
          : this.goalDirection,
      targetValue: data.targetValue.present
          ? data.targetValue.value
          : this.targetValue,
      unit: data.unit.present ? data.unit.value : this.unit,
      quickIncrements: data.quickIncrements.present
          ? data.quickIncrements.value
          : this.quickIncrements,
      scheduleVersionsJson: data.scheduleVersionsJson.present
          ? data.scheduleVersionsJson.value
          : this.scheduleVersionsJson,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      pausedFrom: data.pausedFrom.present
          ? data.pausedFrom.value
          : this.pausedFrom,
      pausedUntil: data.pausedUntil.present
          ? data.pausedUntil.value
          : this.pausedUntil,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      remindersJson: data.remindersJson.present
          ? data.remindersJson.value
          : this.remindersJson,
      streakRuleOverrideJson: data.streakRuleOverrideJson.present
          ? data.streakRuleOverrideJson.value
          : this.streakRuleOverrideJson,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      checklistItemsJson: data.checklistItemsJson.present
          ? data.checklistItemsJson.value
          : this.checklistItemsJson,
      choiceOptionsJson: data.choiceOptionsJson.present
          ? data.choiceOptionsJson.value
          : this.choiceOptionsJson,
      ratingScale: data.ratingScale.present
          ? data.ratingScale.value
          : this.ratingScale,
      measurementRangeJson: data.measurementRangeJson.present
          ? data.measurementRangeJson.value
          : this.measurementRangeJson,
      monthlyGoalDays: data.monthlyGoalDays.present
          ? data.monthlyGoalDays.value
          : this.monthlyGoalDays,
      minimumVersionJson: data.minimumVersionJson.present
          ? data.minimumVersionJson.value
          : this.minimumVersionJson,
      cue: data.cue.present ? data.cue.value : this.cue,
      followOnHabitId: data.followOnHabitId.present
          ? data.followOnHabitId.value
          : this.followOnHabitId,
      linkedSourcesJson: data.linkedSourcesJson.present
          ? data.linkedSourcesJson.value
          : this.linkedSourcesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HabitRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('iconKey: $iconKey, ')
          ..write('colorValue: $colorValue, ')
          ..write('categoryId: $categoryId, ')
          ..write('tags: $tags, ')
          ..write('trackingMode: $trackingMode, ')
          ..write('goalDirection: $goalDirection, ')
          ..write('targetValue: $targetValue, ')
          ..write('unit: $unit, ')
          ..write('quickIncrements: $quickIncrements, ')
          ..write('scheduleVersionsJson: $scheduleVersionsJson, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('pausedFrom: $pausedFrom, ')
          ..write('pausedUntil: $pausedUntil, ')
          ..write('isArchived: $isArchived, ')
          ..write('remindersJson: $remindersJson, ')
          ..write('streakRuleOverrideJson: $streakRuleOverrideJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('checklistItemsJson: $checklistItemsJson, ')
          ..write('choiceOptionsJson: $choiceOptionsJson, ')
          ..write('ratingScale: $ratingScale, ')
          ..write('measurementRangeJson: $measurementRangeJson, ')
          ..write('monthlyGoalDays: $monthlyGoalDays, ')
          ..write('minimumVersionJson: $minimumVersionJson, ')
          ..write('cue: $cue, ')
          ..write('followOnHabitId: $followOnHabitId, ')
          ..write('linkedSourcesJson: $linkedSourcesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    name,
    description,
    iconKey,
    colorValue,
    categoryId,
    tags,
    trackingMode,
    goalDirection,
    targetValue,
    unit,
    quickIncrements,
    scheduleVersionsJson,
    startDate,
    endDate,
    pausedFrom,
    pausedUntil,
    isArchived,
    remindersJson,
    streakRuleOverrideJson,
    sortOrder,
    checklistItemsJson,
    choiceOptionsJson,
    ratingScale,
    measurementRangeJson,
    monthlyGoalDays,
    minimumVersionJson,
    cue,
    followOnHabitId,
    linkedSourcesJson,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HabitRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.name == this.name &&
          other.description == this.description &&
          other.iconKey == this.iconKey &&
          other.colorValue == this.colorValue &&
          other.categoryId == this.categoryId &&
          other.tags == this.tags &&
          other.trackingMode == this.trackingMode &&
          other.goalDirection == this.goalDirection &&
          other.targetValue == this.targetValue &&
          other.unit == this.unit &&
          other.quickIncrements == this.quickIncrements &&
          other.scheduleVersionsJson == this.scheduleVersionsJson &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.pausedFrom == this.pausedFrom &&
          other.pausedUntil == this.pausedUntil &&
          other.isArchived == this.isArchived &&
          other.remindersJson == this.remindersJson &&
          other.streakRuleOverrideJson == this.streakRuleOverrideJson &&
          other.sortOrder == this.sortOrder &&
          other.checklistItemsJson == this.checklistItemsJson &&
          other.choiceOptionsJson == this.choiceOptionsJson &&
          other.ratingScale == this.ratingScale &&
          other.measurementRangeJson == this.measurementRangeJson &&
          other.monthlyGoalDays == this.monthlyGoalDays &&
          other.minimumVersionJson == this.minimumVersionJson &&
          other.cue == this.cue &&
          other.followOnHabitId == this.followOnHabitId &&
          other.linkedSourcesJson == this.linkedSourcesJson);
}

class HabitsCompanion extends UpdateCompanion<HabitRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> name;
  final Value<String?> description;
  final Value<String> iconKey;
  final Value<int> colorValue;
  final Value<String?> categoryId;
  final Value<List<String>> tags;
  final Value<TrackingMode> trackingMode;
  final Value<GoalDirection> goalDirection;
  final Value<double> targetValue;
  final Value<String?> unit;
  final Value<List<double>> quickIncrements;
  final Value<String> scheduleVersionsJson;
  final Value<String> startDate;
  final Value<String?> endDate;
  final Value<String?> pausedFrom;
  final Value<String?> pausedUntil;
  final Value<bool> isArchived;
  final Value<String> remindersJson;
  final Value<String?> streakRuleOverrideJson;
  final Value<double> sortOrder;
  final Value<String?> checklistItemsJson;
  final Value<String?> choiceOptionsJson;
  final Value<int> ratingScale;
  final Value<String?> measurementRangeJson;
  final Value<int?> monthlyGoalDays;
  final Value<String?> minimumVersionJson;
  final Value<String?> cue;
  final Value<String?> followOnHabitId;
  final Value<String?> linkedSourcesJson;
  final Value<int> rowid;
  const HabitsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.tags = const Value.absent(),
    this.trackingMode = const Value.absent(),
    this.goalDirection = const Value.absent(),
    this.targetValue = const Value.absent(),
    this.unit = const Value.absent(),
    this.quickIncrements = const Value.absent(),
    this.scheduleVersionsJson = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.pausedFrom = const Value.absent(),
    this.pausedUntil = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.remindersJson = const Value.absent(),
    this.streakRuleOverrideJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.checklistItemsJson = const Value.absent(),
    this.choiceOptionsJson = const Value.absent(),
    this.ratingScale = const Value.absent(),
    this.measurementRangeJson = const Value.absent(),
    this.monthlyGoalDays = const Value.absent(),
    this.minimumVersionJson = const Value.absent(),
    this.cue = const Value.absent(),
    this.followOnHabitId = const Value.absent(),
    this.linkedSourcesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HabitsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    required String iconKey,
    required int colorValue,
    this.categoryId = const Value.absent(),
    this.tags = const Value.absent(),
    this.trackingMode = const Value.absent(),
    this.goalDirection = const Value.absent(),
    this.targetValue = const Value.absent(),
    this.unit = const Value.absent(),
    this.quickIncrements = const Value.absent(),
    this.scheduleVersionsJson = const Value.absent(),
    required String startDate,
    this.endDate = const Value.absent(),
    this.pausedFrom = const Value.absent(),
    this.pausedUntil = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.remindersJson = const Value.absent(),
    this.streakRuleOverrideJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.checklistItemsJson = const Value.absent(),
    this.choiceOptionsJson = const Value.absent(),
    this.ratingScale = const Value.absent(),
    this.measurementRangeJson = const Value.absent(),
    this.monthlyGoalDays = const Value.absent(),
    this.minimumVersionJson = const Value.absent(),
    this.cue = const Value.absent(),
    this.followOnHabitId = const Value.absent(),
    this.linkedSourcesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       name = Value(name),
       iconKey = Value(iconKey),
       colorValue = Value(colorValue),
       startDate = Value(startDate);
  static Insertable<HabitRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? iconKey,
    Expression<int>? colorValue,
    Expression<String>? categoryId,
    Expression<String>? tags,
    Expression<String>? trackingMode,
    Expression<String>? goalDirection,
    Expression<double>? targetValue,
    Expression<String>? unit,
    Expression<String>? quickIncrements,
    Expression<String>? scheduleVersionsJson,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? pausedFrom,
    Expression<String>? pausedUntil,
    Expression<bool>? isArchived,
    Expression<String>? remindersJson,
    Expression<String>? streakRuleOverrideJson,
    Expression<double>? sortOrder,
    Expression<String>? checklistItemsJson,
    Expression<String>? choiceOptionsJson,
    Expression<int>? ratingScale,
    Expression<String>? measurementRangeJson,
    Expression<int>? monthlyGoalDays,
    Expression<String>? minimumVersionJson,
    Expression<String>? cue,
    Expression<String>? followOnHabitId,
    Expression<String>? linkedSourcesJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (iconKey != null) 'icon_key': iconKey,
      if (colorValue != null) 'color_value': colorValue,
      if (categoryId != null) 'category_id': categoryId,
      if (tags != null) 'tags': tags,
      if (trackingMode != null) 'tracking_mode': trackingMode,
      if (goalDirection != null) 'goal_direction': goalDirection,
      if (targetValue != null) 'target_value': targetValue,
      if (unit != null) 'unit': unit,
      if (quickIncrements != null) 'quick_increments': quickIncrements,
      if (scheduleVersionsJson != null)
        'schedule_versions_json': scheduleVersionsJson,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (pausedFrom != null) 'paused_from': pausedFrom,
      if (pausedUntil != null) 'paused_until': pausedUntil,
      if (isArchived != null) 'is_archived': isArchived,
      if (remindersJson != null) 'reminders_json': remindersJson,
      if (streakRuleOverrideJson != null)
        'streak_rule_override_json': streakRuleOverrideJson,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (checklistItemsJson != null)
        'checklist_items_json': checklistItemsJson,
      if (choiceOptionsJson != null) 'choice_options_json': choiceOptionsJson,
      if (ratingScale != null) 'rating_scale': ratingScale,
      if (measurementRangeJson != null)
        'measurement_range_json': measurementRangeJson,
      if (monthlyGoalDays != null) 'monthly_goal_days': monthlyGoalDays,
      if (minimumVersionJson != null)
        'minimum_version_json': minimumVersionJson,
      if (cue != null) 'cue': cue,
      if (followOnHabitId != null) 'follow_on_habit_id': followOnHabitId,
      if (linkedSourcesJson != null) 'linked_sources_json': linkedSourcesJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HabitsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? name,
    Value<String?>? description,
    Value<String>? iconKey,
    Value<int>? colorValue,
    Value<String?>? categoryId,
    Value<List<String>>? tags,
    Value<TrackingMode>? trackingMode,
    Value<GoalDirection>? goalDirection,
    Value<double>? targetValue,
    Value<String?>? unit,
    Value<List<double>>? quickIncrements,
    Value<String>? scheduleVersionsJson,
    Value<String>? startDate,
    Value<String?>? endDate,
    Value<String?>? pausedFrom,
    Value<String?>? pausedUntil,
    Value<bool>? isArchived,
    Value<String>? remindersJson,
    Value<String?>? streakRuleOverrideJson,
    Value<double>? sortOrder,
    Value<String?>? checklistItemsJson,
    Value<String?>? choiceOptionsJson,
    Value<int>? ratingScale,
    Value<String?>? measurementRangeJson,
    Value<int?>? monthlyGoalDays,
    Value<String?>? minimumVersionJson,
    Value<String?>? cue,
    Value<String?>? followOnHabitId,
    Value<String?>? linkedSourcesJson,
    Value<int>? rowid,
  }) {
    return HabitsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      name: name ?? this.name,
      description: description ?? this.description,
      iconKey: iconKey ?? this.iconKey,
      colorValue: colorValue ?? this.colorValue,
      categoryId: categoryId ?? this.categoryId,
      tags: tags ?? this.tags,
      trackingMode: trackingMode ?? this.trackingMode,
      goalDirection: goalDirection ?? this.goalDirection,
      targetValue: targetValue ?? this.targetValue,
      unit: unit ?? this.unit,
      quickIncrements: quickIncrements ?? this.quickIncrements,
      scheduleVersionsJson: scheduleVersionsJson ?? this.scheduleVersionsJson,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      pausedFrom: pausedFrom ?? this.pausedFrom,
      pausedUntil: pausedUntil ?? this.pausedUntil,
      isArchived: isArchived ?? this.isArchived,
      remindersJson: remindersJson ?? this.remindersJson,
      streakRuleOverrideJson:
          streakRuleOverrideJson ?? this.streakRuleOverrideJson,
      sortOrder: sortOrder ?? this.sortOrder,
      checklistItemsJson: checklistItemsJson ?? this.checklistItemsJson,
      choiceOptionsJson: choiceOptionsJson ?? this.choiceOptionsJson,
      ratingScale: ratingScale ?? this.ratingScale,
      measurementRangeJson: measurementRangeJson ?? this.measurementRangeJson,
      monthlyGoalDays: monthlyGoalDays ?? this.monthlyGoalDays,
      minimumVersionJson: minimumVersionJson ?? this.minimumVersionJson,
      cue: cue ?? this.cue,
      followOnHabitId: followOnHabitId ?? this.followOnHabitId,
      linkedSourcesJson: linkedSourcesJson ?? this.linkedSourcesJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(
        $HabitsTable.$convertertags.toSql(tags.value),
      );
    }
    if (trackingMode.present) {
      map['tracking_mode'] = Variable<String>(
        $HabitsTable.$convertertrackingMode.toSql(trackingMode.value),
      );
    }
    if (goalDirection.present) {
      map['goal_direction'] = Variable<String>(
        $HabitsTable.$convertergoalDirection.toSql(goalDirection.value),
      );
    }
    if (targetValue.present) {
      map['target_value'] = Variable<double>(targetValue.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (quickIncrements.present) {
      map['quick_increments'] = Variable<String>(
        $HabitsTable.$converterquickIncrements.toSql(quickIncrements.value),
      );
    }
    if (scheduleVersionsJson.present) {
      map['schedule_versions_json'] = Variable<String>(
        scheduleVersionsJson.value,
      );
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (pausedFrom.present) {
      map['paused_from'] = Variable<String>(pausedFrom.value);
    }
    if (pausedUntil.present) {
      map['paused_until'] = Variable<String>(pausedUntil.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (remindersJson.present) {
      map['reminders_json'] = Variable<String>(remindersJson.value);
    }
    if (streakRuleOverrideJson.present) {
      map['streak_rule_override_json'] = Variable<String>(
        streakRuleOverrideJson.value,
      );
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<double>(sortOrder.value);
    }
    if (checklistItemsJson.present) {
      map['checklist_items_json'] = Variable<String>(checklistItemsJson.value);
    }
    if (choiceOptionsJson.present) {
      map['choice_options_json'] = Variable<String>(choiceOptionsJson.value);
    }
    if (ratingScale.present) {
      map['rating_scale'] = Variable<int>(ratingScale.value);
    }
    if (measurementRangeJson.present) {
      map['measurement_range_json'] = Variable<String>(
        measurementRangeJson.value,
      );
    }
    if (monthlyGoalDays.present) {
      map['monthly_goal_days'] = Variable<int>(monthlyGoalDays.value);
    }
    if (minimumVersionJson.present) {
      map['minimum_version_json'] = Variable<String>(minimumVersionJson.value);
    }
    if (cue.present) {
      map['cue'] = Variable<String>(cue.value);
    }
    if (followOnHabitId.present) {
      map['follow_on_habit_id'] = Variable<String>(followOnHabitId.value);
    }
    if (linkedSourcesJson.present) {
      map['linked_sources_json'] = Variable<String>(linkedSourcesJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('iconKey: $iconKey, ')
          ..write('colorValue: $colorValue, ')
          ..write('categoryId: $categoryId, ')
          ..write('tags: $tags, ')
          ..write('trackingMode: $trackingMode, ')
          ..write('goalDirection: $goalDirection, ')
          ..write('targetValue: $targetValue, ')
          ..write('unit: $unit, ')
          ..write('quickIncrements: $quickIncrements, ')
          ..write('scheduleVersionsJson: $scheduleVersionsJson, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('pausedFrom: $pausedFrom, ')
          ..write('pausedUntil: $pausedUntil, ')
          ..write('isArchived: $isArchived, ')
          ..write('remindersJson: $remindersJson, ')
          ..write('streakRuleOverrideJson: $streakRuleOverrideJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('checklistItemsJson: $checklistItemsJson, ')
          ..write('choiceOptionsJson: $choiceOptionsJson, ')
          ..write('ratingScale: $ratingScale, ')
          ..write('measurementRangeJson: $measurementRangeJson, ')
          ..write('monthlyGoalDays: $monthlyGoalDays, ')
          ..write('minimumVersionJson: $minimumVersionJson, ')
          ..write('cue: $cue, ')
          ..write('followOnHabitId: $followOnHabitId, ')
          ..write('linkedSourcesJson: $linkedSourcesJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HabitLogsTable extends HabitLogs
    with TableInfo<$HabitLogsTable, HabitLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _habitIdMeta = const VerificationMeta(
    'habitId',
  );
  @override
  late final GeneratedColumn<String> habitId = GeneratedColumn<String>(
    'habit_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES habits (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LogStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('normal'),
      ).withConverter<LogStatus>($HabitLogsTable.$converterstatus);
  static const VerificationMeta _targetSnapshotMeta = const VerificationMeta(
    'targetSnapshot',
  );
  @override
  late final GeneratedColumn<double> targetSnapshot = GeneratedColumn<double>(
    'target_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<GoalDirection, String>
  directionSnapshot = GeneratedColumn<String>(
    'direction_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('atLeast'),
  ).withConverter<GoalDirection>($HabitLogsTable.$converterdirectionSnapshot);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<int> mood = GeneratedColumn<int>(
    'mood',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<int> completedAt = GeneratedColumn<int>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checklistStateJsonMeta =
      const VerificationMeta('checklistStateJson');
  @override
  late final GeneratedColumn<String> checklistStateJson =
      GeneratedColumn<String>(
        'checklist_state_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _choiceKeyMeta = const VerificationMeta(
    'choiceKey',
  );
  @override
  late final GeneratedColumn<String> choiceKey = GeneratedColumn<String>(
    'choice_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _textValueMeta = const VerificationMeta(
    'textValue',
  );
  @override
  late final GeneratedColumn<String> textValue = GeneratedColumn<String>(
    'text_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    habitId,
    dateKey,
    value,
    status,
    targetSnapshot,
    directionSnapshot,
    note,
    mood,
    completedAt,
    checklistStateJson,
    choiceKey,
    textValue,
    rating,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<HabitLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('habit_id')) {
      context.handle(
        _habitIdMeta,
        habitId.isAcceptableOrUnknown(data['habit_id']!, _habitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_habitIdMeta);
    }
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    if (data.containsKey('target_snapshot')) {
      context.handle(
        _targetSnapshotMeta,
        targetSnapshot.isAcceptableOrUnknown(
          data['target_snapshot']!,
          _targetSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('mood')) {
      context.handle(
        _moodMeta,
        mood.isAcceptableOrUnknown(data['mood']!, _moodMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('checklist_state_json')) {
      context.handle(
        _checklistStateJsonMeta,
        checklistStateJson.isAcceptableOrUnknown(
          data['checklist_state_json']!,
          _checklistStateJsonMeta,
        ),
      );
    }
    if (data.containsKey('choice_key')) {
      context.handle(
        _choiceKeyMeta,
        choiceKey.isAcceptableOrUnknown(data['choice_key']!, _choiceKeyMeta),
      );
    }
    if (data.containsKey('text_value')) {
      context.handle(
        _textValueMeta,
        textValue.isAcceptableOrUnknown(data['text_value']!, _textValueMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HabitLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HabitLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      habitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}habit_id'],
      )!,
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
      status: $HabitLogsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      targetSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_snapshot'],
      )!,
      directionSnapshot: $HabitLogsTable.$converterdirectionSnapshot.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}direction_snapshot'],
        )!,
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      mood: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mood'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_at'],
      ),
      checklistStateJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checklist_state_json'],
      ),
      choiceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}choice_key'],
      ),
      textValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_value'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      ),
    );
  }

  @override
  $HabitLogsTable createAlias(String alias) {
    return $HabitLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LogStatus, String, String> $converterstatus =
      const EnumNameConverter<LogStatus>(LogStatus.values);
  static JsonTypeConverter2<GoalDirection, String, String>
  $converterdirectionSnapshot = const EnumNameConverter<GoalDirection>(
    GoalDirection.values,
  );
}

class HabitLogRow extends DataClass implements Insertable<HabitLogRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String habitId;
  final String dateKey;
  final double value;
  final LogStatus status;
  final double targetSnapshot;
  final GoalDirection directionSnapshot;
  final String? note;
  final int? mood;
  final int? completedAt;
  final String? checklistStateJson;
  final String? choiceKey;
  final String? textValue;
  final int? rating;
  const HabitLogRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.habitId,
    required this.dateKey,
    required this.value,
    required this.status,
    required this.targetSnapshot,
    required this.directionSnapshot,
    this.note,
    this.mood,
    this.completedAt,
    this.checklistStateJson,
    this.choiceKey,
    this.textValue,
    this.rating,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['habit_id'] = Variable<String>(habitId);
    map['date_key'] = Variable<String>(dateKey);
    map['value'] = Variable<double>(value);
    {
      map['status'] = Variable<String>(
        $HabitLogsTable.$converterstatus.toSql(status),
      );
    }
    map['target_snapshot'] = Variable<double>(targetSnapshot);
    {
      map['direction_snapshot'] = Variable<String>(
        $HabitLogsTable.$converterdirectionSnapshot.toSql(directionSnapshot),
      );
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || mood != null) {
      map['mood'] = Variable<int>(mood);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<int>(completedAt);
    }
    if (!nullToAbsent || checklistStateJson != null) {
      map['checklist_state_json'] = Variable<String>(checklistStateJson);
    }
    if (!nullToAbsent || choiceKey != null) {
      map['choice_key'] = Variable<String>(choiceKey);
    }
    if (!nullToAbsent || textValue != null) {
      map['text_value'] = Variable<String>(textValue);
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<int>(rating);
    }
    return map;
  }

  HabitLogsCompanion toCompanion(bool nullToAbsent) {
    return HabitLogsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      habitId: Value(habitId),
      dateKey: Value(dateKey),
      value: Value(value),
      status: Value(status),
      targetSnapshot: Value(targetSnapshot),
      directionSnapshot: Value(directionSnapshot),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      mood: mood == null && nullToAbsent ? const Value.absent() : Value(mood),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      checklistStateJson: checklistStateJson == null && nullToAbsent
          ? const Value.absent()
          : Value(checklistStateJson),
      choiceKey: choiceKey == null && nullToAbsent
          ? const Value.absent()
          : Value(choiceKey),
      textValue: textValue == null && nullToAbsent
          ? const Value.absent()
          : Value(textValue),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
    );
  }

  factory HabitLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HabitLogRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      habitId: serializer.fromJson<String>(json['habitId']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      value: serializer.fromJson<double>(json['value']),
      status: $HabitLogsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      targetSnapshot: serializer.fromJson<double>(json['targetSnapshot']),
      directionSnapshot: $HabitLogsTable.$converterdirectionSnapshot.fromJson(
        serializer.fromJson<String>(json['directionSnapshot']),
      ),
      note: serializer.fromJson<String?>(json['note']),
      mood: serializer.fromJson<int?>(json['mood']),
      completedAt: serializer.fromJson<int?>(json['completedAt']),
      checklistStateJson: serializer.fromJson<String?>(
        json['checklistStateJson'],
      ),
      choiceKey: serializer.fromJson<String?>(json['choiceKey']),
      textValue: serializer.fromJson<String?>(json['textValue']),
      rating: serializer.fromJson<int?>(json['rating']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'habitId': serializer.toJson<String>(habitId),
      'dateKey': serializer.toJson<String>(dateKey),
      'value': serializer.toJson<double>(value),
      'status': serializer.toJson<String>(
        $HabitLogsTable.$converterstatus.toJson(status),
      ),
      'targetSnapshot': serializer.toJson<double>(targetSnapshot),
      'directionSnapshot': serializer.toJson<String>(
        $HabitLogsTable.$converterdirectionSnapshot.toJson(directionSnapshot),
      ),
      'note': serializer.toJson<String?>(note),
      'mood': serializer.toJson<int?>(mood),
      'completedAt': serializer.toJson<int?>(completedAt),
      'checklistStateJson': serializer.toJson<String?>(checklistStateJson),
      'choiceKey': serializer.toJson<String?>(choiceKey),
      'textValue': serializer.toJson<String?>(textValue),
      'rating': serializer.toJson<int?>(rating),
    };
  }

  HabitLogRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? habitId,
    String? dateKey,
    double? value,
    LogStatus? status,
    double? targetSnapshot,
    GoalDirection? directionSnapshot,
    Value<String?> note = const Value.absent(),
    Value<int?> mood = const Value.absent(),
    Value<int?> completedAt = const Value.absent(),
    Value<String?> checklistStateJson = const Value.absent(),
    Value<String?> choiceKey = const Value.absent(),
    Value<String?> textValue = const Value.absent(),
    Value<int?> rating = const Value.absent(),
  }) => HabitLogRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    habitId: habitId ?? this.habitId,
    dateKey: dateKey ?? this.dateKey,
    value: value ?? this.value,
    status: status ?? this.status,
    targetSnapshot: targetSnapshot ?? this.targetSnapshot,
    directionSnapshot: directionSnapshot ?? this.directionSnapshot,
    note: note.present ? note.value : this.note,
    mood: mood.present ? mood.value : this.mood,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    checklistStateJson: checklistStateJson.present
        ? checklistStateJson.value
        : this.checklistStateJson,
    choiceKey: choiceKey.present ? choiceKey.value : this.choiceKey,
    textValue: textValue.present ? textValue.value : this.textValue,
    rating: rating.present ? rating.value : this.rating,
  );
  HabitLogRow copyWithCompanion(HabitLogsCompanion data) {
    return HabitLogRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      habitId: data.habitId.present ? data.habitId.value : this.habitId,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      value: data.value.present ? data.value.value : this.value,
      status: data.status.present ? data.status.value : this.status,
      targetSnapshot: data.targetSnapshot.present
          ? data.targetSnapshot.value
          : this.targetSnapshot,
      directionSnapshot: data.directionSnapshot.present
          ? data.directionSnapshot.value
          : this.directionSnapshot,
      note: data.note.present ? data.note.value : this.note,
      mood: data.mood.present ? data.mood.value : this.mood,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      checklistStateJson: data.checklistStateJson.present
          ? data.checklistStateJson.value
          : this.checklistStateJson,
      choiceKey: data.choiceKey.present ? data.choiceKey.value : this.choiceKey,
      textValue: data.textValue.present ? data.textValue.value : this.textValue,
      rating: data.rating.present ? data.rating.value : this.rating,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HabitLogRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('habitId: $habitId, ')
          ..write('dateKey: $dateKey, ')
          ..write('value: $value, ')
          ..write('status: $status, ')
          ..write('targetSnapshot: $targetSnapshot, ')
          ..write('directionSnapshot: $directionSnapshot, ')
          ..write('note: $note, ')
          ..write('mood: $mood, ')
          ..write('completedAt: $completedAt, ')
          ..write('checklistStateJson: $checklistStateJson, ')
          ..write('choiceKey: $choiceKey, ')
          ..write('textValue: $textValue, ')
          ..write('rating: $rating')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    habitId,
    dateKey,
    value,
    status,
    targetSnapshot,
    directionSnapshot,
    note,
    mood,
    completedAt,
    checklistStateJson,
    choiceKey,
    textValue,
    rating,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HabitLogRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.habitId == this.habitId &&
          other.dateKey == this.dateKey &&
          other.value == this.value &&
          other.status == this.status &&
          other.targetSnapshot == this.targetSnapshot &&
          other.directionSnapshot == this.directionSnapshot &&
          other.note == this.note &&
          other.mood == this.mood &&
          other.completedAt == this.completedAt &&
          other.checklistStateJson == this.checklistStateJson &&
          other.choiceKey == this.choiceKey &&
          other.textValue == this.textValue &&
          other.rating == this.rating);
}

class HabitLogsCompanion extends UpdateCompanion<HabitLogRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> habitId;
  final Value<String> dateKey;
  final Value<double> value;
  final Value<LogStatus> status;
  final Value<double> targetSnapshot;
  final Value<GoalDirection> directionSnapshot;
  final Value<String?> note;
  final Value<int?> mood;
  final Value<int?> completedAt;
  final Value<String?> checklistStateJson;
  final Value<String?> choiceKey;
  final Value<String?> textValue;
  final Value<int?> rating;
  final Value<int> rowid;
  const HabitLogsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.habitId = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.value = const Value.absent(),
    this.status = const Value.absent(),
    this.targetSnapshot = const Value.absent(),
    this.directionSnapshot = const Value.absent(),
    this.note = const Value.absent(),
    this.mood = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.checklistStateJson = const Value.absent(),
    this.choiceKey = const Value.absent(),
    this.textValue = const Value.absent(),
    this.rating = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HabitLogsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String habitId,
    required String dateKey,
    this.value = const Value.absent(),
    this.status = const Value.absent(),
    this.targetSnapshot = const Value.absent(),
    this.directionSnapshot = const Value.absent(),
    this.note = const Value.absent(),
    this.mood = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.checklistStateJson = const Value.absent(),
    this.choiceKey = const Value.absent(),
    this.textValue = const Value.absent(),
    this.rating = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       habitId = Value(habitId),
       dateKey = Value(dateKey);
  static Insertable<HabitLogRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? habitId,
    Expression<String>? dateKey,
    Expression<double>? value,
    Expression<String>? status,
    Expression<double>? targetSnapshot,
    Expression<String>? directionSnapshot,
    Expression<String>? note,
    Expression<int>? mood,
    Expression<int>? completedAt,
    Expression<String>? checklistStateJson,
    Expression<String>? choiceKey,
    Expression<String>? textValue,
    Expression<int>? rating,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (habitId != null) 'habit_id': habitId,
      if (dateKey != null) 'date_key': dateKey,
      if (value != null) 'value': value,
      if (status != null) 'status': status,
      if (targetSnapshot != null) 'target_snapshot': targetSnapshot,
      if (directionSnapshot != null) 'direction_snapshot': directionSnapshot,
      if (note != null) 'note': note,
      if (mood != null) 'mood': mood,
      if (completedAt != null) 'completed_at': completedAt,
      if (checklistStateJson != null)
        'checklist_state_json': checklistStateJson,
      if (choiceKey != null) 'choice_key': choiceKey,
      if (textValue != null) 'text_value': textValue,
      if (rating != null) 'rating': rating,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HabitLogsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? habitId,
    Value<String>? dateKey,
    Value<double>? value,
    Value<LogStatus>? status,
    Value<double>? targetSnapshot,
    Value<GoalDirection>? directionSnapshot,
    Value<String?>? note,
    Value<int?>? mood,
    Value<int?>? completedAt,
    Value<String?>? checklistStateJson,
    Value<String?>? choiceKey,
    Value<String?>? textValue,
    Value<int?>? rating,
    Value<int>? rowid,
  }) {
    return HabitLogsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      habitId: habitId ?? this.habitId,
      dateKey: dateKey ?? this.dateKey,
      value: value ?? this.value,
      status: status ?? this.status,
      targetSnapshot: targetSnapshot ?? this.targetSnapshot,
      directionSnapshot: directionSnapshot ?? this.directionSnapshot,
      note: note ?? this.note,
      mood: mood ?? this.mood,
      completedAt: completedAt ?? this.completedAt,
      checklistStateJson: checklistStateJson ?? this.checklistStateJson,
      choiceKey: choiceKey ?? this.choiceKey,
      textValue: textValue ?? this.textValue,
      rating: rating ?? this.rating,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (habitId.present) {
      map['habit_id'] = Variable<String>(habitId.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $HabitLogsTable.$converterstatus.toSql(status.value),
      );
    }
    if (targetSnapshot.present) {
      map['target_snapshot'] = Variable<double>(targetSnapshot.value);
    }
    if (directionSnapshot.present) {
      map['direction_snapshot'] = Variable<String>(
        $HabitLogsTable.$converterdirectionSnapshot.toSql(
          directionSnapshot.value,
        ),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (mood.present) {
      map['mood'] = Variable<int>(mood.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<int>(completedAt.value);
    }
    if (checklistStateJson.present) {
      map['checklist_state_json'] = Variable<String>(checklistStateJson.value);
    }
    if (choiceKey.present) {
      map['choice_key'] = Variable<String>(choiceKey.value);
    }
    if (textValue.present) {
      map['text_value'] = Variable<String>(textValue.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitLogsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('habitId: $habitId, ')
          ..write('dateKey: $dateKey, ')
          ..write('value: $value, ')
          ..write('status: $status, ')
          ..write('targetSnapshot: $targetSnapshot, ')
          ..write('directionSnapshot: $directionSnapshot, ')
          ..write('note: $note, ')
          ..write('mood: $mood, ')
          ..write('completedAt: $completedAt, ')
          ..write('checklistStateJson: $checklistStateJson, ')
          ..write('choiceKey: $choiceKey, ')
          ..write('textValue: $textValue, ')
          ..write('rating: $rating, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTableTable extends AppSettingsTable
    with TableInfo<$AppSettingsTableTable, AppSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<AppThemeMode, String> themeMode =
      GeneratedColumn<String>(
        'theme_mode',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('dark'),
      ).withConverter<AppThemeMode>($AppSettingsTableTable.$converterthemeMode);
  static const VerificationMeta _accentColorMeta = const VerificationMeta(
    'accentColor',
  );
  @override
  late final GeneratedColumn<int> accentColor = GeneratedColumn<int>(
    'accent_color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0xFF5EEAD4),
  );
  static const VerificationMeta _primaryColorMeta = const VerificationMeta(
    'primaryColor',
  );
  @override
  late final GeneratedColumn<int> primaryColor = GeneratedColumn<int>(
    'primary_color',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backgroundColorOverrideMeta =
      const VerificationMeta('backgroundColorOverride');
  @override
  late final GeneratedColumn<int> backgroundColorOverride =
      GeneratedColumn<int>(
        'background_color_override',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fontFamilyKeyMeta = const VerificationMeta(
    'fontFamilyKey',
  );
  @override
  late final GeneratedColumn<String> fontFamilyKey = GeneratedColumn<String>(
    'font_family_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('inter'),
  );
  static const VerificationMeta _textScaleMeta = const VerificationMeta(
    'textScale',
  );
  @override
  late final GeneratedColumn<double> textScale = GeneratedColumn<double>(
    'text_scale',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<CardStyle, String> cardStyle =
      GeneratedColumn<String>(
        'card_style',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('expanded'),
      ).withConverter<CardStyle>($AppSettingsTableTable.$convertercardStyle);
  static const VerificationMeta _cornerRadiusMeta = const VerificationMeta(
    'cornerRadius',
  );
  @override
  late final GeneratedColumn<double> cornerRadius = GeneratedColumn<double>(
    'corner_radius',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(16.0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<ViewMode, String>
  defaultViewMode = GeneratedColumn<String>(
    'default_view_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('list'),
  ).withConverter<ViewMode>($AppSettingsTableTable.$converterdefaultViewMode);
  @override
  late final GeneratedColumnWithTypeConverter<HabitGroupBy, String> groupBy =
      GeneratedColumn<String>(
        'group_by',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('none'),
      ).withConverter<HabitGroupBy>($AppSettingsTableTable.$convertergroupBy);
  static const VerificationMeta _weekStartsOnMeta = const VerificationMeta(
    'weekStartsOn',
  );
  @override
  late final GeneratedColumn<int> weekStartsOn = GeneratedColumn<int>(
    'week_starts_on',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(DateTime.monday),
  );
  static const VerificationMeta _dayRolloverHourMeta = const VerificationMeta(
    'dayRolloverHour',
  );
  @override
  late final GeneratedColumn<int> dayRolloverHour = GeneratedColumn<int>(
    'day_rollover_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  static const VerificationMeta _backfillWindowDaysMeta =
      const VerificationMeta('backfillWindowDays');
  @override
  late final GeneratedColumn<int> backfillWindowDays = GeneratedColumn<int>(
    'backfill_window_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hapticsMeta = const VerificationMeta(
    'haptics',
  );
  @override
  late final GeneratedColumn<bool> haptics = GeneratedColumn<bool>(
    'haptics',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("haptics" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _reduceMotionMeta = const VerificationMeta(
    'reduceMotion',
  );
  @override
  late final GeneratedColumn<bool> reduceMotion = GeneratedColumn<bool>(
    'reduce_motion',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reduce_motion" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _allowedRestDaysPerWeekMeta =
      const VerificationMeta('allowedRestDaysPerWeek');
  @override
  late final GeneratedColumn<int> allowedRestDaysPerWeek = GeneratedColumn<int>(
    'allowed_rest_days_per_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _freezeEarnEveryNCompletionsMeta =
      const VerificationMeta('freezeEarnEveryNCompletions');
  @override
  late final GeneratedColumn<int> freezeEarnEveryNCompletions =
      GeneratedColumn<int>(
        'freeze_earn_every_n_completions',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(7),
      );
  static const VerificationMeta _freezeMaxBalanceMeta = const VerificationMeta(
    'freezeMaxBalance',
  );
  @override
  late final GeneratedColumn<int> freezeMaxBalance = GeneratedColumn<int>(
    'freeze_max_balance',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _autoPromptFreezeMeta = const VerificationMeta(
    'autoPromptFreeze',
  );
  @override
  late final GeneratedColumn<bool> autoPromptFreeze = GeneratedColumn<bool>(
    'auto_prompt_freeze',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_prompt_freeze" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _perfectDayThresholdMeta =
      const VerificationMeta('perfectDayThreshold');
  @override
  late final GeneratedColumn<double> perfectDayThreshold =
      GeneratedColumn<double>(
        'perfect_day_threshold',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.80),
      );
  static const VerificationMeta _partialCreditScoringMeta =
      const VerificationMeta('partialCreditScoring');
  @override
  late final GeneratedColumn<bool> partialCreditScoring = GeneratedColumn<bool>(
    'partial_credit_scoring',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("partial_credit_scoring" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _quietHoursStartMeta = const VerificationMeta(
    'quietHoursStart',
  );
  @override
  late final GeneratedColumn<int> quietHoursStart = GeneratedColumn<int>(
    'quiet_hours_start',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quietHoursEndMeta = const VerificationMeta(
    'quietHoursEnd',
  );
  @override
  late final GeneratedColumn<int> quietHoursEnd = GeneratedColumn<int>(
    'quiet_hours_end',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eveningNudgeTimeMeta = const VerificationMeta(
    'eveningNudgeTime',
  );
  @override
  late final GeneratedColumn<int> eveningNudgeTime = GeneratedColumn<int>(
    'evening_nudge_time',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weeklyReviewDayMeta = const VerificationMeta(
    'weeklyReviewDay',
  );
  @override
  late final GeneratedColumn<int> weeklyReviewDay = GeneratedColumn<int>(
    'weekly_review_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(DateTime.sunday),
  );
  static const VerificationMeta _weeklyReviewTimeMeta = const VerificationMeta(
    'weeklyReviewTime',
  );
  @override
  late final GeneratedColumn<int> weeklyReviewTime = GeneratedColumn<int>(
    'weekly_review_time',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1200),
  );
  static const VerificationMeta _defaultSnoozeMinutesMeta =
      const VerificationMeta('defaultSnoozeMinutes');
  @override
  late final GeneratedColumn<int> defaultSnoozeMinutes = GeneratedColumn<int>(
    'default_snooze_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _closeToTrayMeta = const VerificationMeta(
    'closeToTray',
  );
  @override
  late final GeneratedColumn<bool> closeToTray = GeneratedColumn<bool>(
    'close_to_tray',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("close_to_tray" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _launchAtStartupMeta = const VerificationMeta(
    'launchAtStartup',
  );
  @override
  late final GeneratedColumn<bool> launchAtStartup = GeneratedColumn<bool>(
    'launch_at_startup',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("launch_at_startup" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _shortcutOverridesJsonMeta =
      const VerificationMeta('shortcutOverridesJson');
  @override
  late final GeneratedColumn<String> shortcutOverridesJson =
      GeneratedColumn<String>(
        'shortcut_overrides_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _dashboardLayoutJsonMeta =
      const VerificationMeta('dashboardLayoutJson');
  @override
  late final GeneratedColumn<String> dashboardLayoutJson =
      GeneratedColumn<String>(
        'dashboard_layout_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _pointsAndBadgesEnabledMeta =
      const VerificationMeta('pointsAndBadgesEnabled');
  @override
  late final GeneratedColumn<bool> pointsAndBadgesEnabled =
      GeneratedColumn<bool>(
        'points_and_badges_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("points_and_badges_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    themeMode,
    accentColor,
    primaryColor,
    backgroundColorOverride,
    fontFamilyKey,
    textScale,
    cardStyle,
    cornerRadius,
    defaultViewMode,
    groupBy,
    weekStartsOn,
    dayRolloverHour,
    backfillWindowDays,
    haptics,
    reduceMotion,
    allowedRestDaysPerWeek,
    freezeEarnEveryNCompletions,
    freezeMaxBalance,
    autoPromptFreeze,
    perfectDayThreshold,
    partialCreditScoring,
    quietHoursStart,
    quietHoursEnd,
    eveningNudgeTime,
    weeklyReviewDay,
    weeklyReviewTime,
    defaultSnoozeMinutes,
    closeToTray,
    launchAtStartup,
    shortcutOverridesJson,
    dashboardLayoutJson,
    pointsAndBadgesEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('accent_color')) {
      context.handle(
        _accentColorMeta,
        accentColor.isAcceptableOrUnknown(
          data['accent_color']!,
          _accentColorMeta,
        ),
      );
    }
    if (data.containsKey('primary_color')) {
      context.handle(
        _primaryColorMeta,
        primaryColor.isAcceptableOrUnknown(
          data['primary_color']!,
          _primaryColorMeta,
        ),
      );
    }
    if (data.containsKey('background_color_override')) {
      context.handle(
        _backgroundColorOverrideMeta,
        backgroundColorOverride.isAcceptableOrUnknown(
          data['background_color_override']!,
          _backgroundColorOverrideMeta,
        ),
      );
    }
    if (data.containsKey('font_family_key')) {
      context.handle(
        _fontFamilyKeyMeta,
        fontFamilyKey.isAcceptableOrUnknown(
          data['font_family_key']!,
          _fontFamilyKeyMeta,
        ),
      );
    }
    if (data.containsKey('text_scale')) {
      context.handle(
        _textScaleMeta,
        textScale.isAcceptableOrUnknown(data['text_scale']!, _textScaleMeta),
      );
    }
    if (data.containsKey('corner_radius')) {
      context.handle(
        _cornerRadiusMeta,
        cornerRadius.isAcceptableOrUnknown(
          data['corner_radius']!,
          _cornerRadiusMeta,
        ),
      );
    }
    if (data.containsKey('week_starts_on')) {
      context.handle(
        _weekStartsOnMeta,
        weekStartsOn.isAcceptableOrUnknown(
          data['week_starts_on']!,
          _weekStartsOnMeta,
        ),
      );
    }
    if (data.containsKey('day_rollover_hour')) {
      context.handle(
        _dayRolloverHourMeta,
        dayRolloverHour.isAcceptableOrUnknown(
          data['day_rollover_hour']!,
          _dayRolloverHourMeta,
        ),
      );
    }
    if (data.containsKey('backfill_window_days')) {
      context.handle(
        _backfillWindowDaysMeta,
        backfillWindowDays.isAcceptableOrUnknown(
          data['backfill_window_days']!,
          _backfillWindowDaysMeta,
        ),
      );
    }
    if (data.containsKey('haptics')) {
      context.handle(
        _hapticsMeta,
        haptics.isAcceptableOrUnknown(data['haptics']!, _hapticsMeta),
      );
    }
    if (data.containsKey('reduce_motion')) {
      context.handle(
        _reduceMotionMeta,
        reduceMotion.isAcceptableOrUnknown(
          data['reduce_motion']!,
          _reduceMotionMeta,
        ),
      );
    }
    if (data.containsKey('allowed_rest_days_per_week')) {
      context.handle(
        _allowedRestDaysPerWeekMeta,
        allowedRestDaysPerWeek.isAcceptableOrUnknown(
          data['allowed_rest_days_per_week']!,
          _allowedRestDaysPerWeekMeta,
        ),
      );
    }
    if (data.containsKey('freeze_earn_every_n_completions')) {
      context.handle(
        _freezeEarnEveryNCompletionsMeta,
        freezeEarnEveryNCompletions.isAcceptableOrUnknown(
          data['freeze_earn_every_n_completions']!,
          _freezeEarnEveryNCompletionsMeta,
        ),
      );
    }
    if (data.containsKey('freeze_max_balance')) {
      context.handle(
        _freezeMaxBalanceMeta,
        freezeMaxBalance.isAcceptableOrUnknown(
          data['freeze_max_balance']!,
          _freezeMaxBalanceMeta,
        ),
      );
    }
    if (data.containsKey('auto_prompt_freeze')) {
      context.handle(
        _autoPromptFreezeMeta,
        autoPromptFreeze.isAcceptableOrUnknown(
          data['auto_prompt_freeze']!,
          _autoPromptFreezeMeta,
        ),
      );
    }
    if (data.containsKey('perfect_day_threshold')) {
      context.handle(
        _perfectDayThresholdMeta,
        perfectDayThreshold.isAcceptableOrUnknown(
          data['perfect_day_threshold']!,
          _perfectDayThresholdMeta,
        ),
      );
    }
    if (data.containsKey('partial_credit_scoring')) {
      context.handle(
        _partialCreditScoringMeta,
        partialCreditScoring.isAcceptableOrUnknown(
          data['partial_credit_scoring']!,
          _partialCreditScoringMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_start')) {
      context.handle(
        _quietHoursStartMeta,
        quietHoursStart.isAcceptableOrUnknown(
          data['quiet_hours_start']!,
          _quietHoursStartMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_end')) {
      context.handle(
        _quietHoursEndMeta,
        quietHoursEnd.isAcceptableOrUnknown(
          data['quiet_hours_end']!,
          _quietHoursEndMeta,
        ),
      );
    }
    if (data.containsKey('evening_nudge_time')) {
      context.handle(
        _eveningNudgeTimeMeta,
        eveningNudgeTime.isAcceptableOrUnknown(
          data['evening_nudge_time']!,
          _eveningNudgeTimeMeta,
        ),
      );
    }
    if (data.containsKey('weekly_review_day')) {
      context.handle(
        _weeklyReviewDayMeta,
        weeklyReviewDay.isAcceptableOrUnknown(
          data['weekly_review_day']!,
          _weeklyReviewDayMeta,
        ),
      );
    }
    if (data.containsKey('weekly_review_time')) {
      context.handle(
        _weeklyReviewTimeMeta,
        weeklyReviewTime.isAcceptableOrUnknown(
          data['weekly_review_time']!,
          _weeklyReviewTimeMeta,
        ),
      );
    }
    if (data.containsKey('default_snooze_minutes')) {
      context.handle(
        _defaultSnoozeMinutesMeta,
        defaultSnoozeMinutes.isAcceptableOrUnknown(
          data['default_snooze_minutes']!,
          _defaultSnoozeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('close_to_tray')) {
      context.handle(
        _closeToTrayMeta,
        closeToTray.isAcceptableOrUnknown(
          data['close_to_tray']!,
          _closeToTrayMeta,
        ),
      );
    }
    if (data.containsKey('launch_at_startup')) {
      context.handle(
        _launchAtStartupMeta,
        launchAtStartup.isAcceptableOrUnknown(
          data['launch_at_startup']!,
          _launchAtStartupMeta,
        ),
      );
    }
    if (data.containsKey('shortcut_overrides_json')) {
      context.handle(
        _shortcutOverridesJsonMeta,
        shortcutOverridesJson.isAcceptableOrUnknown(
          data['shortcut_overrides_json']!,
          _shortcutOverridesJsonMeta,
        ),
      );
    }
    if (data.containsKey('dashboard_layout_json')) {
      context.handle(
        _dashboardLayoutJsonMeta,
        dashboardLayoutJson.isAcceptableOrUnknown(
          data['dashboard_layout_json']!,
          _dashboardLayoutJsonMeta,
        ),
      );
    }
    if (data.containsKey('points_and_badges_enabled')) {
      context.handle(
        _pointsAndBadgesEnabledMeta,
        pointsAndBadgesEnabled.isAcceptableOrUnknown(
          data['points_and_badges_enabled']!,
          _pointsAndBadgesEnabledMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      themeMode: $AppSettingsTableTable.$converterthemeMode.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}theme_mode'],
        )!,
      ),
      accentColor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accent_color'],
      )!,
      primaryColor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}primary_color'],
      ),
      backgroundColorOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}background_color_override'],
      ),
      fontFamilyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}font_family_key'],
      )!,
      textScale: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}text_scale'],
      )!,
      cardStyle: $AppSettingsTableTable.$convertercardStyle.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}card_style'],
        )!,
      ),
      cornerRadius: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}corner_radius'],
      )!,
      defaultViewMode: $AppSettingsTableTable.$converterdefaultViewMode.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}default_view_mode'],
        )!,
      ),
      groupBy: $AppSettingsTableTable.$convertergroupBy.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}group_by'],
        )!,
      ),
      weekStartsOn: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}week_starts_on'],
      )!,
      dayRolloverHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_rollover_hour'],
      )!,
      backfillWindowDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}backfill_window_days'],
      )!,
      haptics: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}haptics'],
      )!,
      reduceMotion: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reduce_motion'],
      )!,
      allowedRestDaysPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}allowed_rest_days_per_week'],
      )!,
      freezeEarnEveryNCompletions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}freeze_earn_every_n_completions'],
      )!,
      freezeMaxBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}freeze_max_balance'],
      )!,
      autoPromptFreeze: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_prompt_freeze'],
      )!,
      perfectDayThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}perfect_day_threshold'],
      )!,
      partialCreditScoring: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}partial_credit_scoring'],
      )!,
      quietHoursStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_hours_start'],
      ),
      quietHoursEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_hours_end'],
      ),
      eveningNudgeTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}evening_nudge_time'],
      ),
      weeklyReviewDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_review_day'],
      )!,
      weeklyReviewTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_review_time'],
      )!,
      defaultSnoozeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_snooze_minutes'],
      )!,
      closeToTray: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}close_to_tray'],
      )!,
      launchAtStartup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}launch_at_startup'],
      )!,
      shortcutOverridesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shortcut_overrides_json'],
      )!,
      dashboardLayoutJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dashboard_layout_json'],
      )!,
      pointsAndBadgesEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}points_and_badges_enabled'],
      )!,
    );
  }

  @override
  $AppSettingsTableTable createAlias(String alias) {
    return $AppSettingsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AppThemeMode, String, String> $converterthemeMode =
      const EnumNameConverter<AppThemeMode>(AppThemeMode.values);
  static JsonTypeConverter2<CardStyle, String, String> $convertercardStyle =
      const EnumNameConverter<CardStyle>(CardStyle.values);
  static JsonTypeConverter2<ViewMode, String, String>
  $converterdefaultViewMode = const EnumNameConverter<ViewMode>(
    ViewMode.values,
  );
  static JsonTypeConverter2<HabitGroupBy, String, String> $convertergroupBy =
      const EnumNameConverter<HabitGroupBy>(HabitGroupBy.values);
}

class AppSettingsRow extends DataClass implements Insertable<AppSettingsRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final AppThemeMode themeMode;
  final int accentColor;
  final int? primaryColor;
  final int? backgroundColorOverride;
  final String fontFamilyKey;
  final double textScale;
  final CardStyle cardStyle;
  final double cornerRadius;
  final ViewMode defaultViewMode;
  final HabitGroupBy groupBy;
  final int weekStartsOn;
  final int dayRolloverHour;
  final int backfillWindowDays;
  final bool haptics;
  final bool reduceMotion;
  final int allowedRestDaysPerWeek;
  final int freezeEarnEveryNCompletions;
  final int freezeMaxBalance;
  final bool autoPromptFreeze;
  final double perfectDayThreshold;
  final bool partialCreditScoring;
  final int? quietHoursStart;
  final int? quietHoursEnd;
  final int? eveningNudgeTime;
  final int weeklyReviewDay;
  final int weeklyReviewTime;
  final int defaultSnoozeMinutes;
  final bool closeToTray;
  final bool launchAtStartup;
  final String shortcutOverridesJson;
  final String dashboardLayoutJson;
  final bool pointsAndBadgesEnabled;
  const AppSettingsRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.themeMode,
    required this.accentColor,
    this.primaryColor,
    this.backgroundColorOverride,
    required this.fontFamilyKey,
    required this.textScale,
    required this.cardStyle,
    required this.cornerRadius,
    required this.defaultViewMode,
    required this.groupBy,
    required this.weekStartsOn,
    required this.dayRolloverHour,
    required this.backfillWindowDays,
    required this.haptics,
    required this.reduceMotion,
    required this.allowedRestDaysPerWeek,
    required this.freezeEarnEveryNCompletions,
    required this.freezeMaxBalance,
    required this.autoPromptFreeze,
    required this.perfectDayThreshold,
    required this.partialCreditScoring,
    this.quietHoursStart,
    this.quietHoursEnd,
    this.eveningNudgeTime,
    required this.weeklyReviewDay,
    required this.weeklyReviewTime,
    required this.defaultSnoozeMinutes,
    required this.closeToTray,
    required this.launchAtStartup,
    required this.shortcutOverridesJson,
    required this.dashboardLayoutJson,
    required this.pointsAndBadgesEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    {
      map['theme_mode'] = Variable<String>(
        $AppSettingsTableTable.$converterthemeMode.toSql(themeMode),
      );
    }
    map['accent_color'] = Variable<int>(accentColor);
    if (!nullToAbsent || primaryColor != null) {
      map['primary_color'] = Variable<int>(primaryColor);
    }
    if (!nullToAbsent || backgroundColorOverride != null) {
      map['background_color_override'] = Variable<int>(backgroundColorOverride);
    }
    map['font_family_key'] = Variable<String>(fontFamilyKey);
    map['text_scale'] = Variable<double>(textScale);
    {
      map['card_style'] = Variable<String>(
        $AppSettingsTableTable.$convertercardStyle.toSql(cardStyle),
      );
    }
    map['corner_radius'] = Variable<double>(cornerRadius);
    {
      map['default_view_mode'] = Variable<String>(
        $AppSettingsTableTable.$converterdefaultViewMode.toSql(defaultViewMode),
      );
    }
    {
      map['group_by'] = Variable<String>(
        $AppSettingsTableTable.$convertergroupBy.toSql(groupBy),
      );
    }
    map['week_starts_on'] = Variable<int>(weekStartsOn);
    map['day_rollover_hour'] = Variable<int>(dayRolloverHour);
    map['backfill_window_days'] = Variable<int>(backfillWindowDays);
    map['haptics'] = Variable<bool>(haptics);
    map['reduce_motion'] = Variable<bool>(reduceMotion);
    map['allowed_rest_days_per_week'] = Variable<int>(allowedRestDaysPerWeek);
    map['freeze_earn_every_n_completions'] = Variable<int>(
      freezeEarnEveryNCompletions,
    );
    map['freeze_max_balance'] = Variable<int>(freezeMaxBalance);
    map['auto_prompt_freeze'] = Variable<bool>(autoPromptFreeze);
    map['perfect_day_threshold'] = Variable<double>(perfectDayThreshold);
    map['partial_credit_scoring'] = Variable<bool>(partialCreditScoring);
    if (!nullToAbsent || quietHoursStart != null) {
      map['quiet_hours_start'] = Variable<int>(quietHoursStart);
    }
    if (!nullToAbsent || quietHoursEnd != null) {
      map['quiet_hours_end'] = Variable<int>(quietHoursEnd);
    }
    if (!nullToAbsent || eveningNudgeTime != null) {
      map['evening_nudge_time'] = Variable<int>(eveningNudgeTime);
    }
    map['weekly_review_day'] = Variable<int>(weeklyReviewDay);
    map['weekly_review_time'] = Variable<int>(weeklyReviewTime);
    map['default_snooze_minutes'] = Variable<int>(defaultSnoozeMinutes);
    map['close_to_tray'] = Variable<bool>(closeToTray);
    map['launch_at_startup'] = Variable<bool>(launchAtStartup);
    map['shortcut_overrides_json'] = Variable<String>(shortcutOverridesJson);
    map['dashboard_layout_json'] = Variable<String>(dashboardLayoutJson);
    map['points_and_badges_enabled'] = Variable<bool>(pointsAndBadgesEnabled);
    return map;
  }

  AppSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsTableCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      themeMode: Value(themeMode),
      accentColor: Value(accentColor),
      primaryColor: primaryColor == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryColor),
      backgroundColorOverride: backgroundColorOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(backgroundColorOverride),
      fontFamilyKey: Value(fontFamilyKey),
      textScale: Value(textScale),
      cardStyle: Value(cardStyle),
      cornerRadius: Value(cornerRadius),
      defaultViewMode: Value(defaultViewMode),
      groupBy: Value(groupBy),
      weekStartsOn: Value(weekStartsOn),
      dayRolloverHour: Value(dayRolloverHour),
      backfillWindowDays: Value(backfillWindowDays),
      haptics: Value(haptics),
      reduceMotion: Value(reduceMotion),
      allowedRestDaysPerWeek: Value(allowedRestDaysPerWeek),
      freezeEarnEveryNCompletions: Value(freezeEarnEveryNCompletions),
      freezeMaxBalance: Value(freezeMaxBalance),
      autoPromptFreeze: Value(autoPromptFreeze),
      perfectDayThreshold: Value(perfectDayThreshold),
      partialCreditScoring: Value(partialCreditScoring),
      quietHoursStart: quietHoursStart == null && nullToAbsent
          ? const Value.absent()
          : Value(quietHoursStart),
      quietHoursEnd: quietHoursEnd == null && nullToAbsent
          ? const Value.absent()
          : Value(quietHoursEnd),
      eveningNudgeTime: eveningNudgeTime == null && nullToAbsent
          ? const Value.absent()
          : Value(eveningNudgeTime),
      weeklyReviewDay: Value(weeklyReviewDay),
      weeklyReviewTime: Value(weeklyReviewTime),
      defaultSnoozeMinutes: Value(defaultSnoozeMinutes),
      closeToTray: Value(closeToTray),
      launchAtStartup: Value(launchAtStartup),
      shortcutOverridesJson: Value(shortcutOverridesJson),
      dashboardLayoutJson: Value(dashboardLayoutJson),
      pointsAndBadgesEnabled: Value(pointsAndBadgesEnabled),
    );
  }

  factory AppSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      themeMode: $AppSettingsTableTable.$converterthemeMode.fromJson(
        serializer.fromJson<String>(json['themeMode']),
      ),
      accentColor: serializer.fromJson<int>(json['accentColor']),
      primaryColor: serializer.fromJson<int?>(json['primaryColor']),
      backgroundColorOverride: serializer.fromJson<int?>(
        json['backgroundColorOverride'],
      ),
      fontFamilyKey: serializer.fromJson<String>(json['fontFamilyKey']),
      textScale: serializer.fromJson<double>(json['textScale']),
      cardStyle: $AppSettingsTableTable.$convertercardStyle.fromJson(
        serializer.fromJson<String>(json['cardStyle']),
      ),
      cornerRadius: serializer.fromJson<double>(json['cornerRadius']),
      defaultViewMode: $AppSettingsTableTable.$converterdefaultViewMode
          .fromJson(serializer.fromJson<String>(json['defaultViewMode'])),
      groupBy: $AppSettingsTableTable.$convertergroupBy.fromJson(
        serializer.fromJson<String>(json['groupBy']),
      ),
      weekStartsOn: serializer.fromJson<int>(json['weekStartsOn']),
      dayRolloverHour: serializer.fromJson<int>(json['dayRolloverHour']),
      backfillWindowDays: serializer.fromJson<int>(json['backfillWindowDays']),
      haptics: serializer.fromJson<bool>(json['haptics']),
      reduceMotion: serializer.fromJson<bool>(json['reduceMotion']),
      allowedRestDaysPerWeek: serializer.fromJson<int>(
        json['allowedRestDaysPerWeek'],
      ),
      freezeEarnEveryNCompletions: serializer.fromJson<int>(
        json['freezeEarnEveryNCompletions'],
      ),
      freezeMaxBalance: serializer.fromJson<int>(json['freezeMaxBalance']),
      autoPromptFreeze: serializer.fromJson<bool>(json['autoPromptFreeze']),
      perfectDayThreshold: serializer.fromJson<double>(
        json['perfectDayThreshold'],
      ),
      partialCreditScoring: serializer.fromJson<bool>(
        json['partialCreditScoring'],
      ),
      quietHoursStart: serializer.fromJson<int?>(json['quietHoursStart']),
      quietHoursEnd: serializer.fromJson<int?>(json['quietHoursEnd']),
      eveningNudgeTime: serializer.fromJson<int?>(json['eveningNudgeTime']),
      weeklyReviewDay: serializer.fromJson<int>(json['weeklyReviewDay']),
      weeklyReviewTime: serializer.fromJson<int>(json['weeklyReviewTime']),
      defaultSnoozeMinutes: serializer.fromJson<int>(
        json['defaultSnoozeMinutes'],
      ),
      closeToTray: serializer.fromJson<bool>(json['closeToTray']),
      launchAtStartup: serializer.fromJson<bool>(json['launchAtStartup']),
      shortcutOverridesJson: serializer.fromJson<String>(
        json['shortcutOverridesJson'],
      ),
      dashboardLayoutJson: serializer.fromJson<String>(
        json['dashboardLayoutJson'],
      ),
      pointsAndBadgesEnabled: serializer.fromJson<bool>(
        json['pointsAndBadgesEnabled'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'themeMode': serializer.toJson<String>(
        $AppSettingsTableTable.$converterthemeMode.toJson(themeMode),
      ),
      'accentColor': serializer.toJson<int>(accentColor),
      'primaryColor': serializer.toJson<int?>(primaryColor),
      'backgroundColorOverride': serializer.toJson<int?>(
        backgroundColorOverride,
      ),
      'fontFamilyKey': serializer.toJson<String>(fontFamilyKey),
      'textScale': serializer.toJson<double>(textScale),
      'cardStyle': serializer.toJson<String>(
        $AppSettingsTableTable.$convertercardStyle.toJson(cardStyle),
      ),
      'cornerRadius': serializer.toJson<double>(cornerRadius),
      'defaultViewMode': serializer.toJson<String>(
        $AppSettingsTableTable.$converterdefaultViewMode.toJson(
          defaultViewMode,
        ),
      ),
      'groupBy': serializer.toJson<String>(
        $AppSettingsTableTable.$convertergroupBy.toJson(groupBy),
      ),
      'weekStartsOn': serializer.toJson<int>(weekStartsOn),
      'dayRolloverHour': serializer.toJson<int>(dayRolloverHour),
      'backfillWindowDays': serializer.toJson<int>(backfillWindowDays),
      'haptics': serializer.toJson<bool>(haptics),
      'reduceMotion': serializer.toJson<bool>(reduceMotion),
      'allowedRestDaysPerWeek': serializer.toJson<int>(allowedRestDaysPerWeek),
      'freezeEarnEveryNCompletions': serializer.toJson<int>(
        freezeEarnEveryNCompletions,
      ),
      'freezeMaxBalance': serializer.toJson<int>(freezeMaxBalance),
      'autoPromptFreeze': serializer.toJson<bool>(autoPromptFreeze),
      'perfectDayThreshold': serializer.toJson<double>(perfectDayThreshold),
      'partialCreditScoring': serializer.toJson<bool>(partialCreditScoring),
      'quietHoursStart': serializer.toJson<int?>(quietHoursStart),
      'quietHoursEnd': serializer.toJson<int?>(quietHoursEnd),
      'eveningNudgeTime': serializer.toJson<int?>(eveningNudgeTime),
      'weeklyReviewDay': serializer.toJson<int>(weeklyReviewDay),
      'weeklyReviewTime': serializer.toJson<int>(weeklyReviewTime),
      'defaultSnoozeMinutes': serializer.toJson<int>(defaultSnoozeMinutes),
      'closeToTray': serializer.toJson<bool>(closeToTray),
      'launchAtStartup': serializer.toJson<bool>(launchAtStartup),
      'shortcutOverridesJson': serializer.toJson<String>(shortcutOverridesJson),
      'dashboardLayoutJson': serializer.toJson<String>(dashboardLayoutJson),
      'pointsAndBadgesEnabled': serializer.toJson<bool>(pointsAndBadgesEnabled),
    };
  }

  AppSettingsRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    AppThemeMode? themeMode,
    int? accentColor,
    Value<int?> primaryColor = const Value.absent(),
    Value<int?> backgroundColorOverride = const Value.absent(),
    String? fontFamilyKey,
    double? textScale,
    CardStyle? cardStyle,
    double? cornerRadius,
    ViewMode? defaultViewMode,
    HabitGroupBy? groupBy,
    int? weekStartsOn,
    int? dayRolloverHour,
    int? backfillWindowDays,
    bool? haptics,
    bool? reduceMotion,
    int? allowedRestDaysPerWeek,
    int? freezeEarnEveryNCompletions,
    int? freezeMaxBalance,
    bool? autoPromptFreeze,
    double? perfectDayThreshold,
    bool? partialCreditScoring,
    Value<int?> quietHoursStart = const Value.absent(),
    Value<int?> quietHoursEnd = const Value.absent(),
    Value<int?> eveningNudgeTime = const Value.absent(),
    int? weeklyReviewDay,
    int? weeklyReviewTime,
    int? defaultSnoozeMinutes,
    bool? closeToTray,
    bool? launchAtStartup,
    String? shortcutOverridesJson,
    String? dashboardLayoutJson,
    bool? pointsAndBadgesEnabled,
  }) => AppSettingsRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    themeMode: themeMode ?? this.themeMode,
    accentColor: accentColor ?? this.accentColor,
    primaryColor: primaryColor.present ? primaryColor.value : this.primaryColor,
    backgroundColorOverride: backgroundColorOverride.present
        ? backgroundColorOverride.value
        : this.backgroundColorOverride,
    fontFamilyKey: fontFamilyKey ?? this.fontFamilyKey,
    textScale: textScale ?? this.textScale,
    cardStyle: cardStyle ?? this.cardStyle,
    cornerRadius: cornerRadius ?? this.cornerRadius,
    defaultViewMode: defaultViewMode ?? this.defaultViewMode,
    groupBy: groupBy ?? this.groupBy,
    weekStartsOn: weekStartsOn ?? this.weekStartsOn,
    dayRolloverHour: dayRolloverHour ?? this.dayRolloverHour,
    backfillWindowDays: backfillWindowDays ?? this.backfillWindowDays,
    haptics: haptics ?? this.haptics,
    reduceMotion: reduceMotion ?? this.reduceMotion,
    allowedRestDaysPerWeek:
        allowedRestDaysPerWeek ?? this.allowedRestDaysPerWeek,
    freezeEarnEveryNCompletions:
        freezeEarnEveryNCompletions ?? this.freezeEarnEveryNCompletions,
    freezeMaxBalance: freezeMaxBalance ?? this.freezeMaxBalance,
    autoPromptFreeze: autoPromptFreeze ?? this.autoPromptFreeze,
    perfectDayThreshold: perfectDayThreshold ?? this.perfectDayThreshold,
    partialCreditScoring: partialCreditScoring ?? this.partialCreditScoring,
    quietHoursStart: quietHoursStart.present
        ? quietHoursStart.value
        : this.quietHoursStart,
    quietHoursEnd: quietHoursEnd.present
        ? quietHoursEnd.value
        : this.quietHoursEnd,
    eveningNudgeTime: eveningNudgeTime.present
        ? eveningNudgeTime.value
        : this.eveningNudgeTime,
    weeklyReviewDay: weeklyReviewDay ?? this.weeklyReviewDay,
    weeklyReviewTime: weeklyReviewTime ?? this.weeklyReviewTime,
    defaultSnoozeMinutes: defaultSnoozeMinutes ?? this.defaultSnoozeMinutes,
    closeToTray: closeToTray ?? this.closeToTray,
    launchAtStartup: launchAtStartup ?? this.launchAtStartup,
    shortcutOverridesJson: shortcutOverridesJson ?? this.shortcutOverridesJson,
    dashboardLayoutJson: dashboardLayoutJson ?? this.dashboardLayoutJson,
    pointsAndBadgesEnabled:
        pointsAndBadgesEnabled ?? this.pointsAndBadgesEnabled,
  );
  AppSettingsRow copyWithCompanion(AppSettingsTableCompanion data) {
    return AppSettingsRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      accentColor: data.accentColor.present
          ? data.accentColor.value
          : this.accentColor,
      primaryColor: data.primaryColor.present
          ? data.primaryColor.value
          : this.primaryColor,
      backgroundColorOverride: data.backgroundColorOverride.present
          ? data.backgroundColorOverride.value
          : this.backgroundColorOverride,
      fontFamilyKey: data.fontFamilyKey.present
          ? data.fontFamilyKey.value
          : this.fontFamilyKey,
      textScale: data.textScale.present ? data.textScale.value : this.textScale,
      cardStyle: data.cardStyle.present ? data.cardStyle.value : this.cardStyle,
      cornerRadius: data.cornerRadius.present
          ? data.cornerRadius.value
          : this.cornerRadius,
      defaultViewMode: data.defaultViewMode.present
          ? data.defaultViewMode.value
          : this.defaultViewMode,
      groupBy: data.groupBy.present ? data.groupBy.value : this.groupBy,
      weekStartsOn: data.weekStartsOn.present
          ? data.weekStartsOn.value
          : this.weekStartsOn,
      dayRolloverHour: data.dayRolloverHour.present
          ? data.dayRolloverHour.value
          : this.dayRolloverHour,
      backfillWindowDays: data.backfillWindowDays.present
          ? data.backfillWindowDays.value
          : this.backfillWindowDays,
      haptics: data.haptics.present ? data.haptics.value : this.haptics,
      reduceMotion: data.reduceMotion.present
          ? data.reduceMotion.value
          : this.reduceMotion,
      allowedRestDaysPerWeek: data.allowedRestDaysPerWeek.present
          ? data.allowedRestDaysPerWeek.value
          : this.allowedRestDaysPerWeek,
      freezeEarnEveryNCompletions: data.freezeEarnEveryNCompletions.present
          ? data.freezeEarnEveryNCompletions.value
          : this.freezeEarnEveryNCompletions,
      freezeMaxBalance: data.freezeMaxBalance.present
          ? data.freezeMaxBalance.value
          : this.freezeMaxBalance,
      autoPromptFreeze: data.autoPromptFreeze.present
          ? data.autoPromptFreeze.value
          : this.autoPromptFreeze,
      perfectDayThreshold: data.perfectDayThreshold.present
          ? data.perfectDayThreshold.value
          : this.perfectDayThreshold,
      partialCreditScoring: data.partialCreditScoring.present
          ? data.partialCreditScoring.value
          : this.partialCreditScoring,
      quietHoursStart: data.quietHoursStart.present
          ? data.quietHoursStart.value
          : this.quietHoursStart,
      quietHoursEnd: data.quietHoursEnd.present
          ? data.quietHoursEnd.value
          : this.quietHoursEnd,
      eveningNudgeTime: data.eveningNudgeTime.present
          ? data.eveningNudgeTime.value
          : this.eveningNudgeTime,
      weeklyReviewDay: data.weeklyReviewDay.present
          ? data.weeklyReviewDay.value
          : this.weeklyReviewDay,
      weeklyReviewTime: data.weeklyReviewTime.present
          ? data.weeklyReviewTime.value
          : this.weeklyReviewTime,
      defaultSnoozeMinutes: data.defaultSnoozeMinutes.present
          ? data.defaultSnoozeMinutes.value
          : this.defaultSnoozeMinutes,
      closeToTray: data.closeToTray.present
          ? data.closeToTray.value
          : this.closeToTray,
      launchAtStartup: data.launchAtStartup.present
          ? data.launchAtStartup.value
          : this.launchAtStartup,
      shortcutOverridesJson: data.shortcutOverridesJson.present
          ? data.shortcutOverridesJson.value
          : this.shortcutOverridesJson,
      dashboardLayoutJson: data.dashboardLayoutJson.present
          ? data.dashboardLayoutJson.value
          : this.dashboardLayoutJson,
      pointsAndBadgesEnabled: data.pointsAndBadgesEnabled.present
          ? data.pointsAndBadgesEnabled.value
          : this.pointsAndBadgesEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('themeMode: $themeMode, ')
          ..write('accentColor: $accentColor, ')
          ..write('primaryColor: $primaryColor, ')
          ..write('backgroundColorOverride: $backgroundColorOverride, ')
          ..write('fontFamilyKey: $fontFamilyKey, ')
          ..write('textScale: $textScale, ')
          ..write('cardStyle: $cardStyle, ')
          ..write('cornerRadius: $cornerRadius, ')
          ..write('defaultViewMode: $defaultViewMode, ')
          ..write('groupBy: $groupBy, ')
          ..write('weekStartsOn: $weekStartsOn, ')
          ..write('dayRolloverHour: $dayRolloverHour, ')
          ..write('backfillWindowDays: $backfillWindowDays, ')
          ..write('haptics: $haptics, ')
          ..write('reduceMotion: $reduceMotion, ')
          ..write('allowedRestDaysPerWeek: $allowedRestDaysPerWeek, ')
          ..write('freezeEarnEveryNCompletions: $freezeEarnEveryNCompletions, ')
          ..write('freezeMaxBalance: $freezeMaxBalance, ')
          ..write('autoPromptFreeze: $autoPromptFreeze, ')
          ..write('perfectDayThreshold: $perfectDayThreshold, ')
          ..write('partialCreditScoring: $partialCreditScoring, ')
          ..write('quietHoursStart: $quietHoursStart, ')
          ..write('quietHoursEnd: $quietHoursEnd, ')
          ..write('eveningNudgeTime: $eveningNudgeTime, ')
          ..write('weeklyReviewDay: $weeklyReviewDay, ')
          ..write('weeklyReviewTime: $weeklyReviewTime, ')
          ..write('defaultSnoozeMinutes: $defaultSnoozeMinutes, ')
          ..write('closeToTray: $closeToTray, ')
          ..write('launchAtStartup: $launchAtStartup, ')
          ..write('shortcutOverridesJson: $shortcutOverridesJson, ')
          ..write('dashboardLayoutJson: $dashboardLayoutJson, ')
          ..write('pointsAndBadgesEnabled: $pointsAndBadgesEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    themeMode,
    accentColor,
    primaryColor,
    backgroundColorOverride,
    fontFamilyKey,
    textScale,
    cardStyle,
    cornerRadius,
    defaultViewMode,
    groupBy,
    weekStartsOn,
    dayRolloverHour,
    backfillWindowDays,
    haptics,
    reduceMotion,
    allowedRestDaysPerWeek,
    freezeEarnEveryNCompletions,
    freezeMaxBalance,
    autoPromptFreeze,
    perfectDayThreshold,
    partialCreditScoring,
    quietHoursStart,
    quietHoursEnd,
    eveningNudgeTime,
    weeklyReviewDay,
    weeklyReviewTime,
    defaultSnoozeMinutes,
    closeToTray,
    launchAtStartup,
    shortcutOverridesJson,
    dashboardLayoutJson,
    pointsAndBadgesEnabled,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.themeMode == this.themeMode &&
          other.accentColor == this.accentColor &&
          other.primaryColor == this.primaryColor &&
          other.backgroundColorOverride == this.backgroundColorOverride &&
          other.fontFamilyKey == this.fontFamilyKey &&
          other.textScale == this.textScale &&
          other.cardStyle == this.cardStyle &&
          other.cornerRadius == this.cornerRadius &&
          other.defaultViewMode == this.defaultViewMode &&
          other.groupBy == this.groupBy &&
          other.weekStartsOn == this.weekStartsOn &&
          other.dayRolloverHour == this.dayRolloverHour &&
          other.backfillWindowDays == this.backfillWindowDays &&
          other.haptics == this.haptics &&
          other.reduceMotion == this.reduceMotion &&
          other.allowedRestDaysPerWeek == this.allowedRestDaysPerWeek &&
          other.freezeEarnEveryNCompletions ==
              this.freezeEarnEveryNCompletions &&
          other.freezeMaxBalance == this.freezeMaxBalance &&
          other.autoPromptFreeze == this.autoPromptFreeze &&
          other.perfectDayThreshold == this.perfectDayThreshold &&
          other.partialCreditScoring == this.partialCreditScoring &&
          other.quietHoursStart == this.quietHoursStart &&
          other.quietHoursEnd == this.quietHoursEnd &&
          other.eveningNudgeTime == this.eveningNudgeTime &&
          other.weeklyReviewDay == this.weeklyReviewDay &&
          other.weeklyReviewTime == this.weeklyReviewTime &&
          other.defaultSnoozeMinutes == this.defaultSnoozeMinutes &&
          other.closeToTray == this.closeToTray &&
          other.launchAtStartup == this.launchAtStartup &&
          other.shortcutOverridesJson == this.shortcutOverridesJson &&
          other.dashboardLayoutJson == this.dashboardLayoutJson &&
          other.pointsAndBadgesEnabled == this.pointsAndBadgesEnabled);
}

class AppSettingsTableCompanion extends UpdateCompanion<AppSettingsRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<AppThemeMode> themeMode;
  final Value<int> accentColor;
  final Value<int?> primaryColor;
  final Value<int?> backgroundColorOverride;
  final Value<String> fontFamilyKey;
  final Value<double> textScale;
  final Value<CardStyle> cardStyle;
  final Value<double> cornerRadius;
  final Value<ViewMode> defaultViewMode;
  final Value<HabitGroupBy> groupBy;
  final Value<int> weekStartsOn;
  final Value<int> dayRolloverHour;
  final Value<int> backfillWindowDays;
  final Value<bool> haptics;
  final Value<bool> reduceMotion;
  final Value<int> allowedRestDaysPerWeek;
  final Value<int> freezeEarnEveryNCompletions;
  final Value<int> freezeMaxBalance;
  final Value<bool> autoPromptFreeze;
  final Value<double> perfectDayThreshold;
  final Value<bool> partialCreditScoring;
  final Value<int?> quietHoursStart;
  final Value<int?> quietHoursEnd;
  final Value<int?> eveningNudgeTime;
  final Value<int> weeklyReviewDay;
  final Value<int> weeklyReviewTime;
  final Value<int> defaultSnoozeMinutes;
  final Value<bool> closeToTray;
  final Value<bool> launchAtStartup;
  final Value<String> shortcutOverridesJson;
  final Value<String> dashboardLayoutJson;
  final Value<bool> pointsAndBadgesEnabled;
  final Value<int> rowid;
  const AppSettingsTableCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.accentColor = const Value.absent(),
    this.primaryColor = const Value.absent(),
    this.backgroundColorOverride = const Value.absent(),
    this.fontFamilyKey = const Value.absent(),
    this.textScale = const Value.absent(),
    this.cardStyle = const Value.absent(),
    this.cornerRadius = const Value.absent(),
    this.defaultViewMode = const Value.absent(),
    this.groupBy = const Value.absent(),
    this.weekStartsOn = const Value.absent(),
    this.dayRolloverHour = const Value.absent(),
    this.backfillWindowDays = const Value.absent(),
    this.haptics = const Value.absent(),
    this.reduceMotion = const Value.absent(),
    this.allowedRestDaysPerWeek = const Value.absent(),
    this.freezeEarnEveryNCompletions = const Value.absent(),
    this.freezeMaxBalance = const Value.absent(),
    this.autoPromptFreeze = const Value.absent(),
    this.perfectDayThreshold = const Value.absent(),
    this.partialCreditScoring = const Value.absent(),
    this.quietHoursStart = const Value.absent(),
    this.quietHoursEnd = const Value.absent(),
    this.eveningNudgeTime = const Value.absent(),
    this.weeklyReviewDay = const Value.absent(),
    this.weeklyReviewTime = const Value.absent(),
    this.defaultSnoozeMinutes = const Value.absent(),
    this.closeToTray = const Value.absent(),
    this.launchAtStartup = const Value.absent(),
    this.shortcutOverridesJson = const Value.absent(),
    this.dashboardLayoutJson = const Value.absent(),
    this.pointsAndBadgesEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsTableCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.accentColor = const Value.absent(),
    this.primaryColor = const Value.absent(),
    this.backgroundColorOverride = const Value.absent(),
    this.fontFamilyKey = const Value.absent(),
    this.textScale = const Value.absent(),
    this.cardStyle = const Value.absent(),
    this.cornerRadius = const Value.absent(),
    this.defaultViewMode = const Value.absent(),
    this.groupBy = const Value.absent(),
    this.weekStartsOn = const Value.absent(),
    this.dayRolloverHour = const Value.absent(),
    this.backfillWindowDays = const Value.absent(),
    this.haptics = const Value.absent(),
    this.reduceMotion = const Value.absent(),
    this.allowedRestDaysPerWeek = const Value.absent(),
    this.freezeEarnEveryNCompletions = const Value.absent(),
    this.freezeMaxBalance = const Value.absent(),
    this.autoPromptFreeze = const Value.absent(),
    this.perfectDayThreshold = const Value.absent(),
    this.partialCreditScoring = const Value.absent(),
    this.quietHoursStart = const Value.absent(),
    this.quietHoursEnd = const Value.absent(),
    this.eveningNudgeTime = const Value.absent(),
    this.weeklyReviewDay = const Value.absent(),
    this.weeklyReviewTime = const Value.absent(),
    this.defaultSnoozeMinutes = const Value.absent(),
    this.closeToTray = const Value.absent(),
    this.launchAtStartup = const Value.absent(),
    this.shortcutOverridesJson = const Value.absent(),
    this.dashboardLayoutJson = const Value.absent(),
    this.pointsAndBadgesEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId);
  static Insertable<AppSettingsRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? themeMode,
    Expression<int>? accentColor,
    Expression<int>? primaryColor,
    Expression<int>? backgroundColorOverride,
    Expression<String>? fontFamilyKey,
    Expression<double>? textScale,
    Expression<String>? cardStyle,
    Expression<double>? cornerRadius,
    Expression<String>? defaultViewMode,
    Expression<String>? groupBy,
    Expression<int>? weekStartsOn,
    Expression<int>? dayRolloverHour,
    Expression<int>? backfillWindowDays,
    Expression<bool>? haptics,
    Expression<bool>? reduceMotion,
    Expression<int>? allowedRestDaysPerWeek,
    Expression<int>? freezeEarnEveryNCompletions,
    Expression<int>? freezeMaxBalance,
    Expression<bool>? autoPromptFreeze,
    Expression<double>? perfectDayThreshold,
    Expression<bool>? partialCreditScoring,
    Expression<int>? quietHoursStart,
    Expression<int>? quietHoursEnd,
    Expression<int>? eveningNudgeTime,
    Expression<int>? weeklyReviewDay,
    Expression<int>? weeklyReviewTime,
    Expression<int>? defaultSnoozeMinutes,
    Expression<bool>? closeToTray,
    Expression<bool>? launchAtStartup,
    Expression<String>? shortcutOverridesJson,
    Expression<String>? dashboardLayoutJson,
    Expression<bool>? pointsAndBadgesEnabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (themeMode != null) 'theme_mode': themeMode,
      if (accentColor != null) 'accent_color': accentColor,
      if (primaryColor != null) 'primary_color': primaryColor,
      if (backgroundColorOverride != null)
        'background_color_override': backgroundColorOverride,
      if (fontFamilyKey != null) 'font_family_key': fontFamilyKey,
      if (textScale != null) 'text_scale': textScale,
      if (cardStyle != null) 'card_style': cardStyle,
      if (cornerRadius != null) 'corner_radius': cornerRadius,
      if (defaultViewMode != null) 'default_view_mode': defaultViewMode,
      if (groupBy != null) 'group_by': groupBy,
      if (weekStartsOn != null) 'week_starts_on': weekStartsOn,
      if (dayRolloverHour != null) 'day_rollover_hour': dayRolloverHour,
      if (backfillWindowDays != null)
        'backfill_window_days': backfillWindowDays,
      if (haptics != null) 'haptics': haptics,
      if (reduceMotion != null) 'reduce_motion': reduceMotion,
      if (allowedRestDaysPerWeek != null)
        'allowed_rest_days_per_week': allowedRestDaysPerWeek,
      if (freezeEarnEveryNCompletions != null)
        'freeze_earn_every_n_completions': freezeEarnEveryNCompletions,
      if (freezeMaxBalance != null) 'freeze_max_balance': freezeMaxBalance,
      if (autoPromptFreeze != null) 'auto_prompt_freeze': autoPromptFreeze,
      if (perfectDayThreshold != null)
        'perfect_day_threshold': perfectDayThreshold,
      if (partialCreditScoring != null)
        'partial_credit_scoring': partialCreditScoring,
      if (quietHoursStart != null) 'quiet_hours_start': quietHoursStart,
      if (quietHoursEnd != null) 'quiet_hours_end': quietHoursEnd,
      if (eveningNudgeTime != null) 'evening_nudge_time': eveningNudgeTime,
      if (weeklyReviewDay != null) 'weekly_review_day': weeklyReviewDay,
      if (weeklyReviewTime != null) 'weekly_review_time': weeklyReviewTime,
      if (defaultSnoozeMinutes != null)
        'default_snooze_minutes': defaultSnoozeMinutes,
      if (closeToTray != null) 'close_to_tray': closeToTray,
      if (launchAtStartup != null) 'launch_at_startup': launchAtStartup,
      if (shortcutOverridesJson != null)
        'shortcut_overrides_json': shortcutOverridesJson,
      if (dashboardLayoutJson != null)
        'dashboard_layout_json': dashboardLayoutJson,
      if (pointsAndBadgesEnabled != null)
        'points_and_badges_enabled': pointsAndBadgesEnabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsTableCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<AppThemeMode>? themeMode,
    Value<int>? accentColor,
    Value<int?>? primaryColor,
    Value<int?>? backgroundColorOverride,
    Value<String>? fontFamilyKey,
    Value<double>? textScale,
    Value<CardStyle>? cardStyle,
    Value<double>? cornerRadius,
    Value<ViewMode>? defaultViewMode,
    Value<HabitGroupBy>? groupBy,
    Value<int>? weekStartsOn,
    Value<int>? dayRolloverHour,
    Value<int>? backfillWindowDays,
    Value<bool>? haptics,
    Value<bool>? reduceMotion,
    Value<int>? allowedRestDaysPerWeek,
    Value<int>? freezeEarnEveryNCompletions,
    Value<int>? freezeMaxBalance,
    Value<bool>? autoPromptFreeze,
    Value<double>? perfectDayThreshold,
    Value<bool>? partialCreditScoring,
    Value<int?>? quietHoursStart,
    Value<int?>? quietHoursEnd,
    Value<int?>? eveningNudgeTime,
    Value<int>? weeklyReviewDay,
    Value<int>? weeklyReviewTime,
    Value<int>? defaultSnoozeMinutes,
    Value<bool>? closeToTray,
    Value<bool>? launchAtStartup,
    Value<String>? shortcutOverridesJson,
    Value<String>? dashboardLayoutJson,
    Value<bool>? pointsAndBadgesEnabled,
    Value<int>? rowid,
  }) {
    return AppSettingsTableCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      themeMode: themeMode ?? this.themeMode,
      accentColor: accentColor ?? this.accentColor,
      primaryColor: primaryColor ?? this.primaryColor,
      backgroundColorOverride:
          backgroundColorOverride ?? this.backgroundColorOverride,
      fontFamilyKey: fontFamilyKey ?? this.fontFamilyKey,
      textScale: textScale ?? this.textScale,
      cardStyle: cardStyle ?? this.cardStyle,
      cornerRadius: cornerRadius ?? this.cornerRadius,
      defaultViewMode: defaultViewMode ?? this.defaultViewMode,
      groupBy: groupBy ?? this.groupBy,
      weekStartsOn: weekStartsOn ?? this.weekStartsOn,
      dayRolloverHour: dayRolloverHour ?? this.dayRolloverHour,
      backfillWindowDays: backfillWindowDays ?? this.backfillWindowDays,
      haptics: haptics ?? this.haptics,
      reduceMotion: reduceMotion ?? this.reduceMotion,
      allowedRestDaysPerWeek:
          allowedRestDaysPerWeek ?? this.allowedRestDaysPerWeek,
      freezeEarnEveryNCompletions:
          freezeEarnEveryNCompletions ?? this.freezeEarnEveryNCompletions,
      freezeMaxBalance: freezeMaxBalance ?? this.freezeMaxBalance,
      autoPromptFreeze: autoPromptFreeze ?? this.autoPromptFreeze,
      perfectDayThreshold: perfectDayThreshold ?? this.perfectDayThreshold,
      partialCreditScoring: partialCreditScoring ?? this.partialCreditScoring,
      quietHoursStart: quietHoursStart ?? this.quietHoursStart,
      quietHoursEnd: quietHoursEnd ?? this.quietHoursEnd,
      eveningNudgeTime: eveningNudgeTime ?? this.eveningNudgeTime,
      weeklyReviewDay: weeklyReviewDay ?? this.weeklyReviewDay,
      weeklyReviewTime: weeklyReviewTime ?? this.weeklyReviewTime,
      defaultSnoozeMinutes: defaultSnoozeMinutes ?? this.defaultSnoozeMinutes,
      closeToTray: closeToTray ?? this.closeToTray,
      launchAtStartup: launchAtStartup ?? this.launchAtStartup,
      shortcutOverridesJson:
          shortcutOverridesJson ?? this.shortcutOverridesJson,
      dashboardLayoutJson: dashboardLayoutJson ?? this.dashboardLayoutJson,
      pointsAndBadgesEnabled:
          pointsAndBadgesEnabled ?? this.pointsAndBadgesEnabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(
        $AppSettingsTableTable.$converterthemeMode.toSql(themeMode.value),
      );
    }
    if (accentColor.present) {
      map['accent_color'] = Variable<int>(accentColor.value);
    }
    if (primaryColor.present) {
      map['primary_color'] = Variable<int>(primaryColor.value);
    }
    if (backgroundColorOverride.present) {
      map['background_color_override'] = Variable<int>(
        backgroundColorOverride.value,
      );
    }
    if (fontFamilyKey.present) {
      map['font_family_key'] = Variable<String>(fontFamilyKey.value);
    }
    if (textScale.present) {
      map['text_scale'] = Variable<double>(textScale.value);
    }
    if (cardStyle.present) {
      map['card_style'] = Variable<String>(
        $AppSettingsTableTable.$convertercardStyle.toSql(cardStyle.value),
      );
    }
    if (cornerRadius.present) {
      map['corner_radius'] = Variable<double>(cornerRadius.value);
    }
    if (defaultViewMode.present) {
      map['default_view_mode'] = Variable<String>(
        $AppSettingsTableTable.$converterdefaultViewMode.toSql(
          defaultViewMode.value,
        ),
      );
    }
    if (groupBy.present) {
      map['group_by'] = Variable<String>(
        $AppSettingsTableTable.$convertergroupBy.toSql(groupBy.value),
      );
    }
    if (weekStartsOn.present) {
      map['week_starts_on'] = Variable<int>(weekStartsOn.value);
    }
    if (dayRolloverHour.present) {
      map['day_rollover_hour'] = Variable<int>(dayRolloverHour.value);
    }
    if (backfillWindowDays.present) {
      map['backfill_window_days'] = Variable<int>(backfillWindowDays.value);
    }
    if (haptics.present) {
      map['haptics'] = Variable<bool>(haptics.value);
    }
    if (reduceMotion.present) {
      map['reduce_motion'] = Variable<bool>(reduceMotion.value);
    }
    if (allowedRestDaysPerWeek.present) {
      map['allowed_rest_days_per_week'] = Variable<int>(
        allowedRestDaysPerWeek.value,
      );
    }
    if (freezeEarnEveryNCompletions.present) {
      map['freeze_earn_every_n_completions'] = Variable<int>(
        freezeEarnEveryNCompletions.value,
      );
    }
    if (freezeMaxBalance.present) {
      map['freeze_max_balance'] = Variable<int>(freezeMaxBalance.value);
    }
    if (autoPromptFreeze.present) {
      map['auto_prompt_freeze'] = Variable<bool>(autoPromptFreeze.value);
    }
    if (perfectDayThreshold.present) {
      map['perfect_day_threshold'] = Variable<double>(
        perfectDayThreshold.value,
      );
    }
    if (partialCreditScoring.present) {
      map['partial_credit_scoring'] = Variable<bool>(
        partialCreditScoring.value,
      );
    }
    if (quietHoursStart.present) {
      map['quiet_hours_start'] = Variable<int>(quietHoursStart.value);
    }
    if (quietHoursEnd.present) {
      map['quiet_hours_end'] = Variable<int>(quietHoursEnd.value);
    }
    if (eveningNudgeTime.present) {
      map['evening_nudge_time'] = Variable<int>(eveningNudgeTime.value);
    }
    if (weeklyReviewDay.present) {
      map['weekly_review_day'] = Variable<int>(weeklyReviewDay.value);
    }
    if (weeklyReviewTime.present) {
      map['weekly_review_time'] = Variable<int>(weeklyReviewTime.value);
    }
    if (defaultSnoozeMinutes.present) {
      map['default_snooze_minutes'] = Variable<int>(defaultSnoozeMinutes.value);
    }
    if (closeToTray.present) {
      map['close_to_tray'] = Variable<bool>(closeToTray.value);
    }
    if (launchAtStartup.present) {
      map['launch_at_startup'] = Variable<bool>(launchAtStartup.value);
    }
    if (shortcutOverridesJson.present) {
      map['shortcut_overrides_json'] = Variable<String>(
        shortcutOverridesJson.value,
      );
    }
    if (dashboardLayoutJson.present) {
      map['dashboard_layout_json'] = Variable<String>(
        dashboardLayoutJson.value,
      );
    }
    if (pointsAndBadgesEnabled.present) {
      map['points_and_badges_enabled'] = Variable<bool>(
        pointsAndBadgesEnabled.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('themeMode: $themeMode, ')
          ..write('accentColor: $accentColor, ')
          ..write('primaryColor: $primaryColor, ')
          ..write('backgroundColorOverride: $backgroundColorOverride, ')
          ..write('fontFamilyKey: $fontFamilyKey, ')
          ..write('textScale: $textScale, ')
          ..write('cardStyle: $cardStyle, ')
          ..write('cornerRadius: $cornerRadius, ')
          ..write('defaultViewMode: $defaultViewMode, ')
          ..write('groupBy: $groupBy, ')
          ..write('weekStartsOn: $weekStartsOn, ')
          ..write('dayRolloverHour: $dayRolloverHour, ')
          ..write('backfillWindowDays: $backfillWindowDays, ')
          ..write('haptics: $haptics, ')
          ..write('reduceMotion: $reduceMotion, ')
          ..write('allowedRestDaysPerWeek: $allowedRestDaysPerWeek, ')
          ..write('freezeEarnEveryNCompletions: $freezeEarnEveryNCompletions, ')
          ..write('freezeMaxBalance: $freezeMaxBalance, ')
          ..write('autoPromptFreeze: $autoPromptFreeze, ')
          ..write('perfectDayThreshold: $perfectDayThreshold, ')
          ..write('partialCreditScoring: $partialCreditScoring, ')
          ..write('quietHoursStart: $quietHoursStart, ')
          ..write('quietHoursEnd: $quietHoursEnd, ')
          ..write('eveningNudgeTime: $eveningNudgeTime, ')
          ..write('weeklyReviewDay: $weeklyReviewDay, ')
          ..write('weeklyReviewTime: $weeklyReviewTime, ')
          ..write('defaultSnoozeMinutes: $defaultSnoozeMinutes, ')
          ..write('closeToTray: $closeToTray, ')
          ..write('launchAtStartup: $launchAtStartup, ')
          ..write('shortcutOverridesJson: $shortcutOverridesJson, ')
          ..write('dashboardLayoutJson: $dashboardLayoutJson, ')
          ..write('pointsAndBadgesEnabled: $pointsAndBadgesEnabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubjectsTable extends Subjects
    with TableInfo<$SubjectsTable, SubjectRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _annualHourGoalMeta = const VerificationMeta(
    'annualHourGoal',
  );
  @override
  late final GeneratedColumn<double> annualHourGoal = GeneratedColumn<double>(
    'annual_hour_goal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _monthlyHourGoalMeta = const VerificationMeta(
    'monthlyHourGoal',
  );
  @override
  late final GeneratedColumn<double> monthlyHourGoal = GeneratedColumn<double>(
    'monthly_hour_goal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _focusNoteMeta = const VerificationMeta(
    'focusNote',
  );
  @override
  late final GeneratedColumn<String> focusNote = GeneratedColumn<String>(
    'focus_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<double> sortOrder = GeneratedColumn<double>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    name,
    colorValue,
    annualHourGoal,
    monthlyHourGoal,
    focusNote,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subjects';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubjectRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('annual_hour_goal')) {
      context.handle(
        _annualHourGoalMeta,
        annualHourGoal.isAcceptableOrUnknown(
          data['annual_hour_goal']!,
          _annualHourGoalMeta,
        ),
      );
    }
    if (data.containsKey('monthly_hour_goal')) {
      context.handle(
        _monthlyHourGoalMeta,
        monthlyHourGoal.isAcceptableOrUnknown(
          data['monthly_hour_goal']!,
          _monthlyHourGoalMeta,
        ),
      );
    }
    if (data.containsKey('focus_note')) {
      context.handle(
        _focusNoteMeta,
        focusNote.isAcceptableOrUnknown(data['focus_note']!, _focusNoteMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubjectRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubjectRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      annualHourGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}annual_hour_goal'],
      )!,
      monthlyHourGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_hour_goal'],
      )!,
      focusNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}focus_note'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $SubjectsTable createAlias(String alias) {
    return $SubjectsTable(attachedDatabase, alias);
  }
}

class SubjectRow extends DataClass implements Insertable<SubjectRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String name;
  final int colorValue;
  final double annualHourGoal;
  final double monthlyHourGoal;
  final String? focusNote;
  final double sortOrder;
  const SubjectRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.name,
    required this.colorValue,
    required this.annualHourGoal,
    required this.monthlyHourGoal,
    this.focusNote,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['name'] = Variable<String>(name);
    map['color_value'] = Variable<int>(colorValue);
    map['annual_hour_goal'] = Variable<double>(annualHourGoal);
    map['monthly_hour_goal'] = Variable<double>(monthlyHourGoal);
    if (!nullToAbsent || focusNote != null) {
      map['focus_note'] = Variable<String>(focusNote);
    }
    map['sort_order'] = Variable<double>(sortOrder);
    return map;
  }

  SubjectsCompanion toCompanion(bool nullToAbsent) {
    return SubjectsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      name: Value(name),
      colorValue: Value(colorValue),
      annualHourGoal: Value(annualHourGoal),
      monthlyHourGoal: Value(monthlyHourGoal),
      focusNote: focusNote == null && nullToAbsent
          ? const Value.absent()
          : Value(focusNote),
      sortOrder: Value(sortOrder),
    );
  }

  factory SubjectRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubjectRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      name: serializer.fromJson<String>(json['name']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      annualHourGoal: serializer.fromJson<double>(json['annualHourGoal']),
      monthlyHourGoal: serializer.fromJson<double>(json['monthlyHourGoal']),
      focusNote: serializer.fromJson<String?>(json['focusNote']),
      sortOrder: serializer.fromJson<double>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'name': serializer.toJson<String>(name),
      'colorValue': serializer.toJson<int>(colorValue),
      'annualHourGoal': serializer.toJson<double>(annualHourGoal),
      'monthlyHourGoal': serializer.toJson<double>(monthlyHourGoal),
      'focusNote': serializer.toJson<String?>(focusNote),
      'sortOrder': serializer.toJson<double>(sortOrder),
    };
  }

  SubjectRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? name,
    int? colorValue,
    double? annualHourGoal,
    double? monthlyHourGoal,
    Value<String?> focusNote = const Value.absent(),
    double? sortOrder,
  }) => SubjectRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    name: name ?? this.name,
    colorValue: colorValue ?? this.colorValue,
    annualHourGoal: annualHourGoal ?? this.annualHourGoal,
    monthlyHourGoal: monthlyHourGoal ?? this.monthlyHourGoal,
    focusNote: focusNote.present ? focusNote.value : this.focusNote,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  SubjectRow copyWithCompanion(SubjectsCompanion data) {
    return SubjectRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      name: data.name.present ? data.name.value : this.name,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      annualHourGoal: data.annualHourGoal.present
          ? data.annualHourGoal.value
          : this.annualHourGoal,
      monthlyHourGoal: data.monthlyHourGoal.present
          ? data.monthlyHourGoal.value
          : this.monthlyHourGoal,
      focusNote: data.focusNote.present ? data.focusNote.value : this.focusNote,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubjectRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('annualHourGoal: $annualHourGoal, ')
          ..write('monthlyHourGoal: $monthlyHourGoal, ')
          ..write('focusNote: $focusNote, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    name,
    colorValue,
    annualHourGoal,
    monthlyHourGoal,
    focusNote,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubjectRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.name == this.name &&
          other.colorValue == this.colorValue &&
          other.annualHourGoal == this.annualHourGoal &&
          other.monthlyHourGoal == this.monthlyHourGoal &&
          other.focusNote == this.focusNote &&
          other.sortOrder == this.sortOrder);
}

class SubjectsCompanion extends UpdateCompanion<SubjectRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> name;
  final Value<int> colorValue;
  final Value<double> annualHourGoal;
  final Value<double> monthlyHourGoal;
  final Value<String?> focusNote;
  final Value<double> sortOrder;
  final Value<int> rowid;
  const SubjectsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.name = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.annualHourGoal = const Value.absent(),
    this.monthlyHourGoal = const Value.absent(),
    this.focusNote = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubjectsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String name,
    required int colorValue,
    this.annualHourGoal = const Value.absent(),
    this.monthlyHourGoal = const Value.absent(),
    this.focusNote = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       name = Value(name),
       colorValue = Value(colorValue);
  static Insertable<SubjectRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? name,
    Expression<int>? colorValue,
    Expression<double>? annualHourGoal,
    Expression<double>? monthlyHourGoal,
    Expression<String>? focusNote,
    Expression<double>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (name != null) 'name': name,
      if (colorValue != null) 'color_value': colorValue,
      if (annualHourGoal != null) 'annual_hour_goal': annualHourGoal,
      if (monthlyHourGoal != null) 'monthly_hour_goal': monthlyHourGoal,
      if (focusNote != null) 'focus_note': focusNote,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubjectsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? name,
    Value<int>? colorValue,
    Value<double>? annualHourGoal,
    Value<double>? monthlyHourGoal,
    Value<String?>? focusNote,
    Value<double>? sortOrder,
    Value<int>? rowid,
  }) {
    return SubjectsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      annualHourGoal: annualHourGoal ?? this.annualHourGoal,
      monthlyHourGoal: monthlyHourGoal ?? this.monthlyHourGoal,
      focusNote: focusNote ?? this.focusNote,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (annualHourGoal.present) {
      map['annual_hour_goal'] = Variable<double>(annualHourGoal.value);
    }
    if (monthlyHourGoal.present) {
      map['monthly_hour_goal'] = Variable<double>(monthlyHourGoal.value);
    }
    if (focusNote.present) {
      map['focus_note'] = Variable<String>(focusNote.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<double>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubjectsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('annualHourGoal: $annualHourGoal, ')
          ..write('monthlyHourGoal: $monthlyHourGoal, ')
          ..write('focusNote: $focusNote, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChaptersTable extends Chapters
    with TableInfo<$ChaptersTable, ChapterRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChaptersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES subjects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ChapterStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('notStarted'),
      ).withConverter<ChapterStatus>($ChaptersTable.$converterstatus);
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<int> doneAt = GeneratedColumn<int>(
    'done_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _revisionCountMeta = const VerificationMeta(
    'revisionCount',
  );
  @override
  late final GeneratedColumn<int> revisionCount = GeneratedColumn<int>(
    'revision_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextRevisionAtMeta = const VerificationMeta(
    'nextRevisionAt',
  );
  @override
  late final GeneratedColumn<int> nextRevisionAt = GeneratedColumn<int>(
    'next_revision_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<double> sortOrder = GeneratedColumn<double>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    subjectId,
    name,
    status,
    doneAt,
    revisionCount,
    nextRevisionAt,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chapters';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChapterRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('done_at')) {
      context.handle(
        _doneAtMeta,
        doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta),
      );
    }
    if (data.containsKey('revision_count')) {
      context.handle(
        _revisionCountMeta,
        revisionCount.isAcceptableOrUnknown(
          data['revision_count']!,
          _revisionCountMeta,
        ),
      );
    }
    if (data.containsKey('next_revision_at')) {
      context.handle(
        _nextRevisionAtMeta,
        nextRevisionAt.isAcceptableOrUnknown(
          data['next_revision_at']!,
          _nextRevisionAtMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChapterRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChapterRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      status: $ChaptersTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      doneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}done_at'],
      ),
      revisionCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision_count'],
      )!,
      nextRevisionAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_revision_at'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $ChaptersTable createAlias(String alias) {
    return $ChaptersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ChapterStatus, String, String> $converterstatus =
      const EnumNameConverter<ChapterStatus>(ChapterStatus.values);
}

class ChapterRow extends DataClass implements Insertable<ChapterRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String subjectId;
  final String name;
  final ChapterStatus status;
  final int? doneAt;
  final int revisionCount;
  final int? nextRevisionAt;
  final double sortOrder;
  const ChapterRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.subjectId,
    required this.name,
    required this.status,
    this.doneAt,
    required this.revisionCount,
    this.nextRevisionAt,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['subject_id'] = Variable<String>(subjectId);
    map['name'] = Variable<String>(name);
    {
      map['status'] = Variable<String>(
        $ChaptersTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || doneAt != null) {
      map['done_at'] = Variable<int>(doneAt);
    }
    map['revision_count'] = Variable<int>(revisionCount);
    if (!nullToAbsent || nextRevisionAt != null) {
      map['next_revision_at'] = Variable<int>(nextRevisionAt);
    }
    map['sort_order'] = Variable<double>(sortOrder);
    return map;
  }

  ChaptersCompanion toCompanion(bool nullToAbsent) {
    return ChaptersCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      subjectId: Value(subjectId),
      name: Value(name),
      status: Value(status),
      doneAt: doneAt == null && nullToAbsent
          ? const Value.absent()
          : Value(doneAt),
      revisionCount: Value(revisionCount),
      nextRevisionAt: nextRevisionAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRevisionAt),
      sortOrder: Value(sortOrder),
    );
  }

  factory ChapterRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChapterRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      name: serializer.fromJson<String>(json['name']),
      status: $ChaptersTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      doneAt: serializer.fromJson<int?>(json['doneAt']),
      revisionCount: serializer.fromJson<int>(json['revisionCount']),
      nextRevisionAt: serializer.fromJson<int?>(json['nextRevisionAt']),
      sortOrder: serializer.fromJson<double>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'subjectId': serializer.toJson<String>(subjectId),
      'name': serializer.toJson<String>(name),
      'status': serializer.toJson<String>(
        $ChaptersTable.$converterstatus.toJson(status),
      ),
      'doneAt': serializer.toJson<int?>(doneAt),
      'revisionCount': serializer.toJson<int>(revisionCount),
      'nextRevisionAt': serializer.toJson<int?>(nextRevisionAt),
      'sortOrder': serializer.toJson<double>(sortOrder),
    };
  }

  ChapterRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? subjectId,
    String? name,
    ChapterStatus? status,
    Value<int?> doneAt = const Value.absent(),
    int? revisionCount,
    Value<int?> nextRevisionAt = const Value.absent(),
    double? sortOrder,
  }) => ChapterRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    subjectId: subjectId ?? this.subjectId,
    name: name ?? this.name,
    status: status ?? this.status,
    doneAt: doneAt.present ? doneAt.value : this.doneAt,
    revisionCount: revisionCount ?? this.revisionCount,
    nextRevisionAt: nextRevisionAt.present
        ? nextRevisionAt.value
        : this.nextRevisionAt,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ChapterRow copyWithCompanion(ChaptersCompanion data) {
    return ChapterRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      name: data.name.present ? data.name.value : this.name,
      status: data.status.present ? data.status.value : this.status,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
      revisionCount: data.revisionCount.present
          ? data.revisionCount.value
          : this.revisionCount,
      nextRevisionAt: data.nextRevisionAt.present
          ? data.nextRevisionAt.value
          : this.nextRevisionAt,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChapterRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('subjectId: $subjectId, ')
          ..write('name: $name, ')
          ..write('status: $status, ')
          ..write('doneAt: $doneAt, ')
          ..write('revisionCount: $revisionCount, ')
          ..write('nextRevisionAt: $nextRevisionAt, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    subjectId,
    name,
    status,
    doneAt,
    revisionCount,
    nextRevisionAt,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChapterRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.subjectId == this.subjectId &&
          other.name == this.name &&
          other.status == this.status &&
          other.doneAt == this.doneAt &&
          other.revisionCount == this.revisionCount &&
          other.nextRevisionAt == this.nextRevisionAt &&
          other.sortOrder == this.sortOrder);
}

class ChaptersCompanion extends UpdateCompanion<ChapterRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> subjectId;
  final Value<String> name;
  final Value<ChapterStatus> status;
  final Value<int?> doneAt;
  final Value<int> revisionCount;
  final Value<int?> nextRevisionAt;
  final Value<double> sortOrder;
  final Value<int> rowid;
  const ChaptersCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.name = const Value.absent(),
    this.status = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.revisionCount = const Value.absent(),
    this.nextRevisionAt = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChaptersCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String subjectId,
    required String name,
    this.status = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.revisionCount = const Value.absent(),
    this.nextRevisionAt = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       subjectId = Value(subjectId),
       name = Value(name);
  static Insertable<ChapterRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? subjectId,
    Expression<String>? name,
    Expression<String>? status,
    Expression<int>? doneAt,
    Expression<int>? revisionCount,
    Expression<int>? nextRevisionAt,
    Expression<double>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (subjectId != null) 'subject_id': subjectId,
      if (name != null) 'name': name,
      if (status != null) 'status': status,
      if (doneAt != null) 'done_at': doneAt,
      if (revisionCount != null) 'revision_count': revisionCount,
      if (nextRevisionAt != null) 'next_revision_at': nextRevisionAt,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChaptersCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? subjectId,
    Value<String>? name,
    Value<ChapterStatus>? status,
    Value<int?>? doneAt,
    Value<int>? revisionCount,
    Value<int?>? nextRevisionAt,
    Value<double>? sortOrder,
    Value<int>? rowid,
  }) {
    return ChaptersCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      subjectId: subjectId ?? this.subjectId,
      name: name ?? this.name,
      status: status ?? this.status,
      doneAt: doneAt ?? this.doneAt,
      revisionCount: revisionCount ?? this.revisionCount,
      nextRevisionAt: nextRevisionAt ?? this.nextRevisionAt,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $ChaptersTable.$converterstatus.toSql(status.value),
      );
    }
    if (doneAt.present) {
      map['done_at'] = Variable<int>(doneAt.value);
    }
    if (revisionCount.present) {
      map['revision_count'] = Variable<int>(revisionCount.value);
    }
    if (nextRevisionAt.present) {
      map['next_revision_at'] = Variable<int>(nextRevisionAt.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<double>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChaptersCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('subjectId: $subjectId, ')
          ..write('name: $name, ')
          ..write('status: $status, ')
          ..write('doneAt: $doneAt, ')
          ..write('revisionCount: $revisionCount, ')
          ..write('nextRevisionAt: $nextRevisionAt, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TimeSessionsTable extends TimeSessions
    with TableInfo<$TimeSessionsTable, TimeSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimeSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _habitIdMeta = const VerificationMeta(
    'habitId',
  );
  @override
  late final GeneratedColumn<String> habitId = GeneratedColumn<String>(
    'habit_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES habits (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta(
    'startAt',
  );
  @override
  late final GeneratedColumn<int> startAt = GeneratedColumn<int>(
    'start_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endAtMeta = const VerificationMeta('endAt');
  @override
  late final GeneratedColumn<int> endAt = GeneratedColumn<int>(
    'end_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _breakMinutesMeta = const VerificationMeta(
    'breakMinutes',
  );
  @override
  late final GeneratedColumn<int> breakMinutes = GeneratedColumn<int>(
    'break_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _netSecondsMeta = const VerificationMeta(
    'netSeconds',
  );
  @override
  late final GeneratedColumn<int> netSeconds = GeneratedColumn<int>(
    'net_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES subjects (id) ON DELETE SET NULL',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<SessionBlockTag, String>
  blockTag = GeneratedColumn<String>(
    'block_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('day'),
  ).withConverter<SessionBlockTag>($TimeSessionsTable.$converterblockTag);
  static const VerificationMeta _focusRatingMeta = const VerificationMeta(
    'focusRating',
  );
  @override
  late final GeneratedColumn<int> focusRating = GeneratedColumn<int>(
    'focus_rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dndMeta = const VerificationMeta('dnd');
  @override
  late final GeneratedColumn<bool> dnd = GeneratedColumn<bool>(
    'dnd',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dnd" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pomodorosMeta = const VerificationMeta(
    'pomodoros',
  );
  @override
  late final GeneratedColumn<int> pomodoros = GeneratedColumn<int>(
    'pomodoros',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    habitId,
    dateKey,
    startAt,
    endAt,
    breakMinutes,
    netSeconds,
    subjectId,
    blockTag,
    focusRating,
    dnd,
    pomodoros,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'time_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimeSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('habit_id')) {
      context.handle(
        _habitIdMeta,
        habitId.isAcceptableOrUnknown(data['habit_id']!, _habitIdMeta),
      );
    }
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(
        _startAtMeta,
        startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startAtMeta);
    }
    if (data.containsKey('end_at')) {
      context.handle(
        _endAtMeta,
        endAt.isAcceptableOrUnknown(data['end_at']!, _endAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endAtMeta);
    }
    if (data.containsKey('break_minutes')) {
      context.handle(
        _breakMinutesMeta,
        breakMinutes.isAcceptableOrUnknown(
          data['break_minutes']!,
          _breakMinutesMeta,
        ),
      );
    }
    if (data.containsKey('net_seconds')) {
      context.handle(
        _netSecondsMeta,
        netSeconds.isAcceptableOrUnknown(data['net_seconds']!, _netSecondsMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    }
    if (data.containsKey('focus_rating')) {
      context.handle(
        _focusRatingMeta,
        focusRating.isAcceptableOrUnknown(
          data['focus_rating']!,
          _focusRatingMeta,
        ),
      );
    }
    if (data.containsKey('dnd')) {
      context.handle(
        _dndMeta,
        dnd.isAcceptableOrUnknown(data['dnd']!, _dndMeta),
      );
    }
    if (data.containsKey('pomodoros')) {
      context.handle(
        _pomodorosMeta,
        pomodoros.isAcceptableOrUnknown(data['pomodoros']!, _pomodorosMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TimeSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimeSessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      habitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}habit_id'],
      ),
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_key'],
      )!,
      startAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_at'],
      )!,
      endAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_at'],
      )!,
      breakMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}break_minutes'],
      )!,
      netSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_seconds'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      ),
      blockTag: $TimeSessionsTable.$converterblockTag.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}block_tag'],
        )!,
      ),
      focusRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}focus_rating'],
      ),
      dnd: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dnd'],
      )!,
      pomodoros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pomodoros'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $TimeSessionsTable createAlias(String alias) {
    return $TimeSessionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SessionBlockTag, String, String>
  $converterblockTag = const EnumNameConverter<SessionBlockTag>(
    SessionBlockTag.values,
  );
}

class TimeSessionRow extends DataClass implements Insertable<TimeSessionRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String? habitId;
  final String dateKey;
  final int startAt;
  final int endAt;
  final int breakMinutes;
  final int netSeconds;
  final String? subjectId;
  final SessionBlockTag blockTag;
  final int? focusRating;
  final bool dnd;
  final int pomodoros;
  final String? note;
  const TimeSessionRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    this.habitId,
    required this.dateKey,
    required this.startAt,
    required this.endAt,
    required this.breakMinutes,
    required this.netSeconds,
    this.subjectId,
    required this.blockTag,
    this.focusRating,
    required this.dnd,
    required this.pomodoros,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    if (!nullToAbsent || habitId != null) {
      map['habit_id'] = Variable<String>(habitId);
    }
    map['date_key'] = Variable<String>(dateKey);
    map['start_at'] = Variable<int>(startAt);
    map['end_at'] = Variable<int>(endAt);
    map['break_minutes'] = Variable<int>(breakMinutes);
    map['net_seconds'] = Variable<int>(netSeconds);
    if (!nullToAbsent || subjectId != null) {
      map['subject_id'] = Variable<String>(subjectId);
    }
    {
      map['block_tag'] = Variable<String>(
        $TimeSessionsTable.$converterblockTag.toSql(blockTag),
      );
    }
    if (!nullToAbsent || focusRating != null) {
      map['focus_rating'] = Variable<int>(focusRating);
    }
    map['dnd'] = Variable<bool>(dnd);
    map['pomodoros'] = Variable<int>(pomodoros);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  TimeSessionsCompanion toCompanion(bool nullToAbsent) {
    return TimeSessionsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      habitId: habitId == null && nullToAbsent
          ? const Value.absent()
          : Value(habitId),
      dateKey: Value(dateKey),
      startAt: Value(startAt),
      endAt: Value(endAt),
      breakMinutes: Value(breakMinutes),
      netSeconds: Value(netSeconds),
      subjectId: subjectId == null && nullToAbsent
          ? const Value.absent()
          : Value(subjectId),
      blockTag: Value(blockTag),
      focusRating: focusRating == null && nullToAbsent
          ? const Value.absent()
          : Value(focusRating),
      dnd: Value(dnd),
      pomodoros: Value(pomodoros),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory TimeSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimeSessionRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      habitId: serializer.fromJson<String?>(json['habitId']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      startAt: serializer.fromJson<int>(json['startAt']),
      endAt: serializer.fromJson<int>(json['endAt']),
      breakMinutes: serializer.fromJson<int>(json['breakMinutes']),
      netSeconds: serializer.fromJson<int>(json['netSeconds']),
      subjectId: serializer.fromJson<String?>(json['subjectId']),
      blockTag: $TimeSessionsTable.$converterblockTag.fromJson(
        serializer.fromJson<String>(json['blockTag']),
      ),
      focusRating: serializer.fromJson<int?>(json['focusRating']),
      dnd: serializer.fromJson<bool>(json['dnd']),
      pomodoros: serializer.fromJson<int>(json['pomodoros']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'habitId': serializer.toJson<String?>(habitId),
      'dateKey': serializer.toJson<String>(dateKey),
      'startAt': serializer.toJson<int>(startAt),
      'endAt': serializer.toJson<int>(endAt),
      'breakMinutes': serializer.toJson<int>(breakMinutes),
      'netSeconds': serializer.toJson<int>(netSeconds),
      'subjectId': serializer.toJson<String?>(subjectId),
      'blockTag': serializer.toJson<String>(
        $TimeSessionsTable.$converterblockTag.toJson(blockTag),
      ),
      'focusRating': serializer.toJson<int?>(focusRating),
      'dnd': serializer.toJson<bool>(dnd),
      'pomodoros': serializer.toJson<int>(pomodoros),
      'note': serializer.toJson<String?>(note),
    };
  }

  TimeSessionRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    Value<String?> habitId = const Value.absent(),
    String? dateKey,
    int? startAt,
    int? endAt,
    int? breakMinutes,
    int? netSeconds,
    Value<String?> subjectId = const Value.absent(),
    SessionBlockTag? blockTag,
    Value<int?> focusRating = const Value.absent(),
    bool? dnd,
    int? pomodoros,
    Value<String?> note = const Value.absent(),
  }) => TimeSessionRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    habitId: habitId.present ? habitId.value : this.habitId,
    dateKey: dateKey ?? this.dateKey,
    startAt: startAt ?? this.startAt,
    endAt: endAt ?? this.endAt,
    breakMinutes: breakMinutes ?? this.breakMinutes,
    netSeconds: netSeconds ?? this.netSeconds,
    subjectId: subjectId.present ? subjectId.value : this.subjectId,
    blockTag: blockTag ?? this.blockTag,
    focusRating: focusRating.present ? focusRating.value : this.focusRating,
    dnd: dnd ?? this.dnd,
    pomodoros: pomodoros ?? this.pomodoros,
    note: note.present ? note.value : this.note,
  );
  TimeSessionRow copyWithCompanion(TimeSessionsCompanion data) {
    return TimeSessionRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      habitId: data.habitId.present ? data.habitId.value : this.habitId,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      breakMinutes: data.breakMinutes.present
          ? data.breakMinutes.value
          : this.breakMinutes,
      netSeconds: data.netSeconds.present
          ? data.netSeconds.value
          : this.netSeconds,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      blockTag: data.blockTag.present ? data.blockTag.value : this.blockTag,
      focusRating: data.focusRating.present
          ? data.focusRating.value
          : this.focusRating,
      dnd: data.dnd.present ? data.dnd.value : this.dnd,
      pomodoros: data.pomodoros.present ? data.pomodoros.value : this.pomodoros,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimeSessionRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('habitId: $habitId, ')
          ..write('dateKey: $dateKey, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('breakMinutes: $breakMinutes, ')
          ..write('netSeconds: $netSeconds, ')
          ..write('subjectId: $subjectId, ')
          ..write('blockTag: $blockTag, ')
          ..write('focusRating: $focusRating, ')
          ..write('dnd: $dnd, ')
          ..write('pomodoros: $pomodoros, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    habitId,
    dateKey,
    startAt,
    endAt,
    breakMinutes,
    netSeconds,
    subjectId,
    blockTag,
    focusRating,
    dnd,
    pomodoros,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimeSessionRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.habitId == this.habitId &&
          other.dateKey == this.dateKey &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.breakMinutes == this.breakMinutes &&
          other.netSeconds == this.netSeconds &&
          other.subjectId == this.subjectId &&
          other.blockTag == this.blockTag &&
          other.focusRating == this.focusRating &&
          other.dnd == this.dnd &&
          other.pomodoros == this.pomodoros &&
          other.note == this.note);
}

class TimeSessionsCompanion extends UpdateCompanion<TimeSessionRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String?> habitId;
  final Value<String> dateKey;
  final Value<int> startAt;
  final Value<int> endAt;
  final Value<int> breakMinutes;
  final Value<int> netSeconds;
  final Value<String?> subjectId;
  final Value<SessionBlockTag> blockTag;
  final Value<int?> focusRating;
  final Value<bool> dnd;
  final Value<int> pomodoros;
  final Value<String?> note;
  final Value<int> rowid;
  const TimeSessionsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.habitId = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.breakMinutes = const Value.absent(),
    this.netSeconds = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.blockTag = const Value.absent(),
    this.focusRating = const Value.absent(),
    this.dnd = const Value.absent(),
    this.pomodoros = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TimeSessionsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    this.habitId = const Value.absent(),
    required String dateKey,
    required int startAt,
    required int endAt,
    this.breakMinutes = const Value.absent(),
    this.netSeconds = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.blockTag = const Value.absent(),
    this.focusRating = const Value.absent(),
    this.dnd = const Value.absent(),
    this.pomodoros = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       dateKey = Value(dateKey),
       startAt = Value(startAt),
       endAt = Value(endAt);
  static Insertable<TimeSessionRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? habitId,
    Expression<String>? dateKey,
    Expression<int>? startAt,
    Expression<int>? endAt,
    Expression<int>? breakMinutes,
    Expression<int>? netSeconds,
    Expression<String>? subjectId,
    Expression<String>? blockTag,
    Expression<int>? focusRating,
    Expression<bool>? dnd,
    Expression<int>? pomodoros,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (habitId != null) 'habit_id': habitId,
      if (dateKey != null) 'date_key': dateKey,
      if (startAt != null) 'start_at': startAt,
      if (endAt != null) 'end_at': endAt,
      if (breakMinutes != null) 'break_minutes': breakMinutes,
      if (netSeconds != null) 'net_seconds': netSeconds,
      if (subjectId != null) 'subject_id': subjectId,
      if (blockTag != null) 'block_tag': blockTag,
      if (focusRating != null) 'focus_rating': focusRating,
      if (dnd != null) 'dnd': dnd,
      if (pomodoros != null) 'pomodoros': pomodoros,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TimeSessionsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String?>? habitId,
    Value<String>? dateKey,
    Value<int>? startAt,
    Value<int>? endAt,
    Value<int>? breakMinutes,
    Value<int>? netSeconds,
    Value<String?>? subjectId,
    Value<SessionBlockTag>? blockTag,
    Value<int?>? focusRating,
    Value<bool>? dnd,
    Value<int>? pomodoros,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return TimeSessionsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      habitId: habitId ?? this.habitId,
      dateKey: dateKey ?? this.dateKey,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      breakMinutes: breakMinutes ?? this.breakMinutes,
      netSeconds: netSeconds ?? this.netSeconds,
      subjectId: subjectId ?? this.subjectId,
      blockTag: blockTag ?? this.blockTag,
      focusRating: focusRating ?? this.focusRating,
      dnd: dnd ?? this.dnd,
      pomodoros: pomodoros ?? this.pomodoros,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (habitId.present) {
      map['habit_id'] = Variable<String>(habitId.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<int>(startAt.value);
    }
    if (endAt.present) {
      map['end_at'] = Variable<int>(endAt.value);
    }
    if (breakMinutes.present) {
      map['break_minutes'] = Variable<int>(breakMinutes.value);
    }
    if (netSeconds.present) {
      map['net_seconds'] = Variable<int>(netSeconds.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (blockTag.present) {
      map['block_tag'] = Variable<String>(
        $TimeSessionsTable.$converterblockTag.toSql(blockTag.value),
      );
    }
    if (focusRating.present) {
      map['focus_rating'] = Variable<int>(focusRating.value);
    }
    if (dnd.present) {
      map['dnd'] = Variable<bool>(dnd.value);
    }
    if (pomodoros.present) {
      map['pomodoros'] = Variable<int>(pomodoros.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimeSessionsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('habitId: $habitId, ')
          ..write('dateKey: $dateKey, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('breakMinutes: $breakMinutes, ')
          ..write('netSeconds: $netSeconds, ')
          ..write('subjectId: $subjectId, ')
          ..write('blockTag: $blockTag, ')
          ..write('focusRating: $focusRating, ')
          ..write('dnd: $dnd, ')
          ..write('pomodoros: $pomodoros, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TestAttemptsTable extends TestAttempts
    with TableInfo<$TestAttemptsTable, TestAttemptRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TestAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _platformNameMeta = const VerificationMeta(
    'platformName',
  );
  @override
  late final GeneratedColumn<String> platformName = GeneratedColumn<String>(
    'platform_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examTierMeta = const VerificationMeta(
    'examTier',
  );
  @override
  late final GeneratedColumn<String> examTier = GeneratedColumn<String>(
    'exam_tier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectionsJsonMeta = const VerificationMeta(
    'sectionsJson',
  );
  @override
  late final GeneratedColumn<String> sectionsJson = GeneratedColumn<String>(
    'sections_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _maxScoreMeta = const VerificationMeta(
    'maxScore',
  );
  @override
  late final GeneratedColumn<double> maxScore = GeneratedColumn<double>(
    'max_score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _scorePercentMeta = const VerificationMeta(
    'scorePercent',
  );
  @override
  late final GeneratedColumn<double> scorePercent = GeneratedColumn<double>(
    'score_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _accuracyPercentMeta = const VerificationMeta(
    'accuracyPercent',
  );
  @override
  late final GeneratedColumn<double> accuracyPercent = GeneratedColumn<double>(
    'accuracy_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _percentileMeta = const VerificationMeta(
    'percentile',
  );
  @override
  late final GeneratedColumn<double> percentile = GeneratedColumn<double>(
    'percentile',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _topLeakMeta = const VerificationMeta(
    'topLeak',
  );
  @override
  late final GeneratedColumn<String> topLeak = GeneratedColumn<String>(
    'top_leak',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  actionItemsJson = GeneratedColumn<String>(
    'action_items_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  ).withConverter<List<String>>($TestAttemptsTable.$converteractionItemsJson);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    dateKey,
    platformName,
    examTier,
    sectionsJson,
    total,
    maxScore,
    scorePercent,
    accuracyPercent,
    percentile,
    topLeak,
    actionItemsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'test_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<TestAttemptRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('platform_name')) {
      context.handle(
        _platformNameMeta,
        platformName.isAcceptableOrUnknown(
          data['platform_name']!,
          _platformNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_platformNameMeta);
    }
    if (data.containsKey('exam_tier')) {
      context.handle(
        _examTierMeta,
        examTier.isAcceptableOrUnknown(data['exam_tier']!, _examTierMeta),
      );
    } else if (isInserting) {
      context.missing(_examTierMeta);
    }
    if (data.containsKey('sections_json')) {
      context.handle(
        _sectionsJsonMeta,
        sectionsJson.isAcceptableOrUnknown(
          data['sections_json']!,
          _sectionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    }
    if (data.containsKey('max_score')) {
      context.handle(
        _maxScoreMeta,
        maxScore.isAcceptableOrUnknown(data['max_score']!, _maxScoreMeta),
      );
    }
    if (data.containsKey('score_percent')) {
      context.handle(
        _scorePercentMeta,
        scorePercent.isAcceptableOrUnknown(
          data['score_percent']!,
          _scorePercentMeta,
        ),
      );
    }
    if (data.containsKey('accuracy_percent')) {
      context.handle(
        _accuracyPercentMeta,
        accuracyPercent.isAcceptableOrUnknown(
          data['accuracy_percent']!,
          _accuracyPercentMeta,
        ),
      );
    }
    if (data.containsKey('percentile')) {
      context.handle(
        _percentileMeta,
        percentile.isAcceptableOrUnknown(data['percentile']!, _percentileMeta),
      );
    }
    if (data.containsKey('top_leak')) {
      context.handle(
        _topLeakMeta,
        topLeak.isAcceptableOrUnknown(data['top_leak']!, _topLeakMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TestAttemptRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TestAttemptRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_key'],
      )!,
      platformName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}platform_name'],
      )!,
      examTier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exam_tier'],
      )!,
      sectionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sections_json'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total'],
      )!,
      maxScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_score'],
      )!,
      scorePercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}score_percent'],
      )!,
      accuracyPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy_percent'],
      )!,
      percentile: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}percentile'],
      ),
      topLeak: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}top_leak'],
      ),
      actionItemsJson: $TestAttemptsTable.$converteractionItemsJson.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}action_items_json'],
        )!,
      ),
    );
  }

  @override
  $TestAttemptsTable createAlias(String alias) {
    return $TestAttemptsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converteractionItemsJson =
      const StringListConverter();
}

class TestAttemptRow extends DataClass implements Insertable<TestAttemptRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String dateKey;
  final String platformName;
  final String examTier;
  final String sectionsJson;
  final double total;
  final double maxScore;
  final double scorePercent;
  final double accuracyPercent;
  final double? percentile;
  final String? topLeak;
  final List<String> actionItemsJson;
  const TestAttemptRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.dateKey,
    required this.platformName,
    required this.examTier,
    required this.sectionsJson,
    required this.total,
    required this.maxScore,
    required this.scorePercent,
    required this.accuracyPercent,
    this.percentile,
    this.topLeak,
    required this.actionItemsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['date_key'] = Variable<String>(dateKey);
    map['platform_name'] = Variable<String>(platformName);
    map['exam_tier'] = Variable<String>(examTier);
    map['sections_json'] = Variable<String>(sectionsJson);
    map['total'] = Variable<double>(total);
    map['max_score'] = Variable<double>(maxScore);
    map['score_percent'] = Variable<double>(scorePercent);
    map['accuracy_percent'] = Variable<double>(accuracyPercent);
    if (!nullToAbsent || percentile != null) {
      map['percentile'] = Variable<double>(percentile);
    }
    if (!nullToAbsent || topLeak != null) {
      map['top_leak'] = Variable<String>(topLeak);
    }
    {
      map['action_items_json'] = Variable<String>(
        $TestAttemptsTable.$converteractionItemsJson.toSql(actionItemsJson),
      );
    }
    return map;
  }

  TestAttemptsCompanion toCompanion(bool nullToAbsent) {
    return TestAttemptsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      dateKey: Value(dateKey),
      platformName: Value(platformName),
      examTier: Value(examTier),
      sectionsJson: Value(sectionsJson),
      total: Value(total),
      maxScore: Value(maxScore),
      scorePercent: Value(scorePercent),
      accuracyPercent: Value(accuracyPercent),
      percentile: percentile == null && nullToAbsent
          ? const Value.absent()
          : Value(percentile),
      topLeak: topLeak == null && nullToAbsent
          ? const Value.absent()
          : Value(topLeak),
      actionItemsJson: Value(actionItemsJson),
    );
  }

  factory TestAttemptRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TestAttemptRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      platformName: serializer.fromJson<String>(json['platformName']),
      examTier: serializer.fromJson<String>(json['examTier']),
      sectionsJson: serializer.fromJson<String>(json['sectionsJson']),
      total: serializer.fromJson<double>(json['total']),
      maxScore: serializer.fromJson<double>(json['maxScore']),
      scorePercent: serializer.fromJson<double>(json['scorePercent']),
      accuracyPercent: serializer.fromJson<double>(json['accuracyPercent']),
      percentile: serializer.fromJson<double?>(json['percentile']),
      topLeak: serializer.fromJson<String?>(json['topLeak']),
      actionItemsJson: serializer.fromJson<List<String>>(
        json['actionItemsJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'dateKey': serializer.toJson<String>(dateKey),
      'platformName': serializer.toJson<String>(platformName),
      'examTier': serializer.toJson<String>(examTier),
      'sectionsJson': serializer.toJson<String>(sectionsJson),
      'total': serializer.toJson<double>(total),
      'maxScore': serializer.toJson<double>(maxScore),
      'scorePercent': serializer.toJson<double>(scorePercent),
      'accuracyPercent': serializer.toJson<double>(accuracyPercent),
      'percentile': serializer.toJson<double?>(percentile),
      'topLeak': serializer.toJson<String?>(topLeak),
      'actionItemsJson': serializer.toJson<List<String>>(actionItemsJson),
    };
  }

  TestAttemptRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? dateKey,
    String? platformName,
    String? examTier,
    String? sectionsJson,
    double? total,
    double? maxScore,
    double? scorePercent,
    double? accuracyPercent,
    Value<double?> percentile = const Value.absent(),
    Value<String?> topLeak = const Value.absent(),
    List<String>? actionItemsJson,
  }) => TestAttemptRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    dateKey: dateKey ?? this.dateKey,
    platformName: platformName ?? this.platformName,
    examTier: examTier ?? this.examTier,
    sectionsJson: sectionsJson ?? this.sectionsJson,
    total: total ?? this.total,
    maxScore: maxScore ?? this.maxScore,
    scorePercent: scorePercent ?? this.scorePercent,
    accuracyPercent: accuracyPercent ?? this.accuracyPercent,
    percentile: percentile.present ? percentile.value : this.percentile,
    topLeak: topLeak.present ? topLeak.value : this.topLeak,
    actionItemsJson: actionItemsJson ?? this.actionItemsJson,
  );
  TestAttemptRow copyWithCompanion(TestAttemptsCompanion data) {
    return TestAttemptRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      platformName: data.platformName.present
          ? data.platformName.value
          : this.platformName,
      examTier: data.examTier.present ? data.examTier.value : this.examTier,
      sectionsJson: data.sectionsJson.present
          ? data.sectionsJson.value
          : this.sectionsJson,
      total: data.total.present ? data.total.value : this.total,
      maxScore: data.maxScore.present ? data.maxScore.value : this.maxScore,
      scorePercent: data.scorePercent.present
          ? data.scorePercent.value
          : this.scorePercent,
      accuracyPercent: data.accuracyPercent.present
          ? data.accuracyPercent.value
          : this.accuracyPercent,
      percentile: data.percentile.present
          ? data.percentile.value
          : this.percentile,
      topLeak: data.topLeak.present ? data.topLeak.value : this.topLeak,
      actionItemsJson: data.actionItemsJson.present
          ? data.actionItemsJson.value
          : this.actionItemsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TestAttemptRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('dateKey: $dateKey, ')
          ..write('platformName: $platformName, ')
          ..write('examTier: $examTier, ')
          ..write('sectionsJson: $sectionsJson, ')
          ..write('total: $total, ')
          ..write('maxScore: $maxScore, ')
          ..write('scorePercent: $scorePercent, ')
          ..write('accuracyPercent: $accuracyPercent, ')
          ..write('percentile: $percentile, ')
          ..write('topLeak: $topLeak, ')
          ..write('actionItemsJson: $actionItemsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    dateKey,
    platformName,
    examTier,
    sectionsJson,
    total,
    maxScore,
    scorePercent,
    accuracyPercent,
    percentile,
    topLeak,
    actionItemsJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TestAttemptRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.dateKey == this.dateKey &&
          other.platformName == this.platformName &&
          other.examTier == this.examTier &&
          other.sectionsJson == this.sectionsJson &&
          other.total == this.total &&
          other.maxScore == this.maxScore &&
          other.scorePercent == this.scorePercent &&
          other.accuracyPercent == this.accuracyPercent &&
          other.percentile == this.percentile &&
          other.topLeak == this.topLeak &&
          other.actionItemsJson == this.actionItemsJson);
}

class TestAttemptsCompanion extends UpdateCompanion<TestAttemptRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> dateKey;
  final Value<String> platformName;
  final Value<String> examTier;
  final Value<String> sectionsJson;
  final Value<double> total;
  final Value<double> maxScore;
  final Value<double> scorePercent;
  final Value<double> accuracyPercent;
  final Value<double?> percentile;
  final Value<String?> topLeak;
  final Value<List<String>> actionItemsJson;
  final Value<int> rowid;
  const TestAttemptsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.platformName = const Value.absent(),
    this.examTier = const Value.absent(),
    this.sectionsJson = const Value.absent(),
    this.total = const Value.absent(),
    this.maxScore = const Value.absent(),
    this.scorePercent = const Value.absent(),
    this.accuracyPercent = const Value.absent(),
    this.percentile = const Value.absent(),
    this.topLeak = const Value.absent(),
    this.actionItemsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TestAttemptsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String dateKey,
    required String platformName,
    required String examTier,
    this.sectionsJson = const Value.absent(),
    this.total = const Value.absent(),
    this.maxScore = const Value.absent(),
    this.scorePercent = const Value.absent(),
    this.accuracyPercent = const Value.absent(),
    this.percentile = const Value.absent(),
    this.topLeak = const Value.absent(),
    this.actionItemsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       dateKey = Value(dateKey),
       platformName = Value(platformName),
       examTier = Value(examTier);
  static Insertable<TestAttemptRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? dateKey,
    Expression<String>? platformName,
    Expression<String>? examTier,
    Expression<String>? sectionsJson,
    Expression<double>? total,
    Expression<double>? maxScore,
    Expression<double>? scorePercent,
    Expression<double>? accuracyPercent,
    Expression<double>? percentile,
    Expression<String>? topLeak,
    Expression<String>? actionItemsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (dateKey != null) 'date_key': dateKey,
      if (platformName != null) 'platform_name': platformName,
      if (examTier != null) 'exam_tier': examTier,
      if (sectionsJson != null) 'sections_json': sectionsJson,
      if (total != null) 'total': total,
      if (maxScore != null) 'max_score': maxScore,
      if (scorePercent != null) 'score_percent': scorePercent,
      if (accuracyPercent != null) 'accuracy_percent': accuracyPercent,
      if (percentile != null) 'percentile': percentile,
      if (topLeak != null) 'top_leak': topLeak,
      if (actionItemsJson != null) 'action_items_json': actionItemsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TestAttemptsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? dateKey,
    Value<String>? platformName,
    Value<String>? examTier,
    Value<String>? sectionsJson,
    Value<double>? total,
    Value<double>? maxScore,
    Value<double>? scorePercent,
    Value<double>? accuracyPercent,
    Value<double?>? percentile,
    Value<String?>? topLeak,
    Value<List<String>>? actionItemsJson,
    Value<int>? rowid,
  }) {
    return TestAttemptsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      dateKey: dateKey ?? this.dateKey,
      platformName: platformName ?? this.platformName,
      examTier: examTier ?? this.examTier,
      sectionsJson: sectionsJson ?? this.sectionsJson,
      total: total ?? this.total,
      maxScore: maxScore ?? this.maxScore,
      scorePercent: scorePercent ?? this.scorePercent,
      accuracyPercent: accuracyPercent ?? this.accuracyPercent,
      percentile: percentile ?? this.percentile,
      topLeak: topLeak ?? this.topLeak,
      actionItemsJson: actionItemsJson ?? this.actionItemsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (platformName.present) {
      map['platform_name'] = Variable<String>(platformName.value);
    }
    if (examTier.present) {
      map['exam_tier'] = Variable<String>(examTier.value);
    }
    if (sectionsJson.present) {
      map['sections_json'] = Variable<String>(sectionsJson.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (maxScore.present) {
      map['max_score'] = Variable<double>(maxScore.value);
    }
    if (scorePercent.present) {
      map['score_percent'] = Variable<double>(scorePercent.value);
    }
    if (accuracyPercent.present) {
      map['accuracy_percent'] = Variable<double>(accuracyPercent.value);
    }
    if (percentile.present) {
      map['percentile'] = Variable<double>(percentile.value);
    }
    if (topLeak.present) {
      map['top_leak'] = Variable<String>(topLeak.value);
    }
    if (actionItemsJson.present) {
      map['action_items_json'] = Variable<String>(
        $TestAttemptsTable.$converteractionItemsJson.toSql(
          actionItemsJson.value,
        ),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TestAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('dateKey: $dateKey, ')
          ..write('platformName: $platformName, ')
          ..write('examTier: $examTier, ')
          ..write('sectionsJson: $sectionsJson, ')
          ..write('total: $total, ')
          ..write('maxScore: $maxScore, ')
          ..write('scorePercent: $scorePercent, ')
          ..write('accuracyPercent: $accuracyPercent, ')
          ..write('percentile: $percentile, ')
          ..write('topLeak: $topLeak, ')
          ..write('actionItemsJson: $actionItemsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ErrorNotesTable extends ErrorNotes
    with TableInfo<$ErrorNotesTable, ErrorNoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ErrorNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _testIdMeta = const VerificationMeta('testId');
  @override
  late final GeneratedColumn<String> testId = GeneratedColumn<String>(
    'test_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES test_attempts (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES subjects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _topicMeta = const VerificationMeta('topic');
  @override
  late final GeneratedColumn<String> topic = GeneratedColumn<String>(
    'topic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<MistakeType, String> mistakeType =
      GeneratedColumn<String>(
        'mistake_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('conceptGap'),
      ).withConverter<MistakeType>($ErrorNotesTable.$convertermistakeType);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resolvedMeta = const VerificationMeta(
    'resolved',
  );
  @override
  late final GeneratedColumn<bool> resolved = GeneratedColumn<bool>(
    'resolved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("resolved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _revisitOnMeta = const VerificationMeta(
    'revisitOn',
  );
  @override
  late final GeneratedColumn<String> revisitOn = GeneratedColumn<String>(
    'revisit_on',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    testId,
    subjectId,
    topic,
    mistakeType,
    note,
    resolved,
    revisitOn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'error_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ErrorNoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('test_id')) {
      context.handle(
        _testIdMeta,
        testId.isAcceptableOrUnknown(data['test_id']!, _testIdMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('topic')) {
      context.handle(
        _topicMeta,
        topic.isAcceptableOrUnknown(data['topic']!, _topicMeta),
      );
    } else if (isInserting) {
      context.missing(_topicMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('resolved')) {
      context.handle(
        _resolvedMeta,
        resolved.isAcceptableOrUnknown(data['resolved']!, _resolvedMeta),
      );
    }
    if (data.containsKey('revisit_on')) {
      context.handle(
        _revisitOnMeta,
        revisitOn.isAcceptableOrUnknown(data['revisit_on']!, _revisitOnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ErrorNoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ErrorNoteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      testId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}test_id'],
      ),
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      topic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic'],
      )!,
      mistakeType: $ErrorNotesTable.$convertermistakeType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mistake_type'],
        )!,
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      resolved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}resolved'],
      )!,
      revisitOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revisit_on'],
      ),
    );
  }

  @override
  $ErrorNotesTable createAlias(String alias) {
    return $ErrorNotesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MistakeType, String, String> $convertermistakeType =
      const EnumNameConverter<MistakeType>(MistakeType.values);
}

class ErrorNoteRow extends DataClass implements Insertable<ErrorNoteRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String? testId;
  final String subjectId;
  final String topic;
  final MistakeType mistakeType;
  final String note;
  final bool resolved;
  final String? revisitOn;
  const ErrorNoteRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    this.testId,
    required this.subjectId,
    required this.topic,
    required this.mistakeType,
    required this.note,
    required this.resolved,
    this.revisitOn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    if (!nullToAbsent || testId != null) {
      map['test_id'] = Variable<String>(testId);
    }
    map['subject_id'] = Variable<String>(subjectId);
    map['topic'] = Variable<String>(topic);
    {
      map['mistake_type'] = Variable<String>(
        $ErrorNotesTable.$convertermistakeType.toSql(mistakeType),
      );
    }
    map['note'] = Variable<String>(note);
    map['resolved'] = Variable<bool>(resolved);
    if (!nullToAbsent || revisitOn != null) {
      map['revisit_on'] = Variable<String>(revisitOn);
    }
    return map;
  }

  ErrorNotesCompanion toCompanion(bool nullToAbsent) {
    return ErrorNotesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      testId: testId == null && nullToAbsent
          ? const Value.absent()
          : Value(testId),
      subjectId: Value(subjectId),
      topic: Value(topic),
      mistakeType: Value(mistakeType),
      note: Value(note),
      resolved: Value(resolved),
      revisitOn: revisitOn == null && nullToAbsent
          ? const Value.absent()
          : Value(revisitOn),
    );
  }

  factory ErrorNoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ErrorNoteRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      testId: serializer.fromJson<String?>(json['testId']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      topic: serializer.fromJson<String>(json['topic']),
      mistakeType: $ErrorNotesTable.$convertermistakeType.fromJson(
        serializer.fromJson<String>(json['mistakeType']),
      ),
      note: serializer.fromJson<String>(json['note']),
      resolved: serializer.fromJson<bool>(json['resolved']),
      revisitOn: serializer.fromJson<String?>(json['revisitOn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'testId': serializer.toJson<String?>(testId),
      'subjectId': serializer.toJson<String>(subjectId),
      'topic': serializer.toJson<String>(topic),
      'mistakeType': serializer.toJson<String>(
        $ErrorNotesTable.$convertermistakeType.toJson(mistakeType),
      ),
      'note': serializer.toJson<String>(note),
      'resolved': serializer.toJson<bool>(resolved),
      'revisitOn': serializer.toJson<String?>(revisitOn),
    };
  }

  ErrorNoteRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    Value<String?> testId = const Value.absent(),
    String? subjectId,
    String? topic,
    MistakeType? mistakeType,
    String? note,
    bool? resolved,
    Value<String?> revisitOn = const Value.absent(),
  }) => ErrorNoteRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    testId: testId.present ? testId.value : this.testId,
    subjectId: subjectId ?? this.subjectId,
    topic: topic ?? this.topic,
    mistakeType: mistakeType ?? this.mistakeType,
    note: note ?? this.note,
    resolved: resolved ?? this.resolved,
    revisitOn: revisitOn.present ? revisitOn.value : this.revisitOn,
  );
  ErrorNoteRow copyWithCompanion(ErrorNotesCompanion data) {
    return ErrorNoteRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      testId: data.testId.present ? data.testId.value : this.testId,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      topic: data.topic.present ? data.topic.value : this.topic,
      mistakeType: data.mistakeType.present
          ? data.mistakeType.value
          : this.mistakeType,
      note: data.note.present ? data.note.value : this.note,
      resolved: data.resolved.present ? data.resolved.value : this.resolved,
      revisitOn: data.revisitOn.present ? data.revisitOn.value : this.revisitOn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ErrorNoteRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('testId: $testId, ')
          ..write('subjectId: $subjectId, ')
          ..write('topic: $topic, ')
          ..write('mistakeType: $mistakeType, ')
          ..write('note: $note, ')
          ..write('resolved: $resolved, ')
          ..write('revisitOn: $revisitOn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    testId,
    subjectId,
    topic,
    mistakeType,
    note,
    resolved,
    revisitOn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ErrorNoteRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.testId == this.testId &&
          other.subjectId == this.subjectId &&
          other.topic == this.topic &&
          other.mistakeType == this.mistakeType &&
          other.note == this.note &&
          other.resolved == this.resolved &&
          other.revisitOn == this.revisitOn);
}

class ErrorNotesCompanion extends UpdateCompanion<ErrorNoteRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String?> testId;
  final Value<String> subjectId;
  final Value<String> topic;
  final Value<MistakeType> mistakeType;
  final Value<String> note;
  final Value<bool> resolved;
  final Value<String?> revisitOn;
  final Value<int> rowid;
  const ErrorNotesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.testId = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.topic = const Value.absent(),
    this.mistakeType = const Value.absent(),
    this.note = const Value.absent(),
    this.resolved = const Value.absent(),
    this.revisitOn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ErrorNotesCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    this.testId = const Value.absent(),
    required String subjectId,
    required String topic,
    this.mistakeType = const Value.absent(),
    required String note,
    this.resolved = const Value.absent(),
    this.revisitOn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       subjectId = Value(subjectId),
       topic = Value(topic),
       note = Value(note);
  static Insertable<ErrorNoteRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? testId,
    Expression<String>? subjectId,
    Expression<String>? topic,
    Expression<String>? mistakeType,
    Expression<String>? note,
    Expression<bool>? resolved,
    Expression<String>? revisitOn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (testId != null) 'test_id': testId,
      if (subjectId != null) 'subject_id': subjectId,
      if (topic != null) 'topic': topic,
      if (mistakeType != null) 'mistake_type': mistakeType,
      if (note != null) 'note': note,
      if (resolved != null) 'resolved': resolved,
      if (revisitOn != null) 'revisit_on': revisitOn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ErrorNotesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String?>? testId,
    Value<String>? subjectId,
    Value<String>? topic,
    Value<MistakeType>? mistakeType,
    Value<String>? note,
    Value<bool>? resolved,
    Value<String?>? revisitOn,
    Value<int>? rowid,
  }) {
    return ErrorNotesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      testId: testId ?? this.testId,
      subjectId: subjectId ?? this.subjectId,
      topic: topic ?? this.topic,
      mistakeType: mistakeType ?? this.mistakeType,
      note: note ?? this.note,
      resolved: resolved ?? this.resolved,
      revisitOn: revisitOn ?? this.revisitOn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (testId.present) {
      map['test_id'] = Variable<String>(testId.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (topic.present) {
      map['topic'] = Variable<String>(topic.value);
    }
    if (mistakeType.present) {
      map['mistake_type'] = Variable<String>(
        $ErrorNotesTable.$convertermistakeType.toSql(mistakeType.value),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (resolved.present) {
      map['resolved'] = Variable<bool>(resolved.value);
    }
    if (revisitOn.present) {
      map['revisit_on'] = Variable<String>(revisitOn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ErrorNotesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('testId: $testId, ')
          ..write('subjectId: $subjectId, ')
          ..write('topic: $topic, ')
          ..write('mistakeType: $mistakeType, ')
          ..write('note: $note, ')
          ..write('resolved: $resolved, ')
          ..write('revisitOn: $revisitOn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExercisesTable extends Exercises
    with TableInfo<$ExercisesTable, ExerciseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startKgMeta = const VerificationMeta(
    'startKg',
  );
  @override
  late final GeneratedColumn<double> startKg = GeneratedColumn<double>(
    'start_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _goal1RmMeta = const VerificationMeta(
    'goal1Rm',
  );
  @override
  late final GeneratedColumn<double> goal1Rm = GeneratedColumn<double>(
    'goal1_rm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<double> sortOrder = GeneratedColumn<double>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    name,
    startKg,
    goal1Rm,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExerciseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('start_kg')) {
      context.handle(
        _startKgMeta,
        startKg.isAcceptableOrUnknown(data['start_kg']!, _startKgMeta),
      );
    }
    if (data.containsKey('goal1_rm')) {
      context.handle(
        _goal1RmMeta,
        goal1Rm.isAcceptableOrUnknown(data['goal1_rm']!, _goal1RmMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExerciseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}start_kg'],
      )!,
      goal1Rm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}goal1_rm'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $ExercisesTable createAlias(String alias) {
    return $ExercisesTable(attachedDatabase, alias);
  }
}

class ExerciseRow extends DataClass implements Insertable<ExerciseRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String name;
  final double startKg;
  final double goal1Rm;
  final double sortOrder;
  const ExerciseRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.name,
    required this.startKg,
    required this.goal1Rm,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['name'] = Variable<String>(name);
    map['start_kg'] = Variable<double>(startKg);
    map['goal1_rm'] = Variable<double>(goal1Rm);
    map['sort_order'] = Variable<double>(sortOrder);
    return map;
  }

  ExercisesCompanion toCompanion(bool nullToAbsent) {
    return ExercisesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      name: Value(name),
      startKg: Value(startKg),
      goal1Rm: Value(goal1Rm),
      sortOrder: Value(sortOrder),
    );
  }

  factory ExerciseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      name: serializer.fromJson<String>(json['name']),
      startKg: serializer.fromJson<double>(json['startKg']),
      goal1Rm: serializer.fromJson<double>(json['goal1Rm']),
      sortOrder: serializer.fromJson<double>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'name': serializer.toJson<String>(name),
      'startKg': serializer.toJson<double>(startKg),
      'goal1Rm': serializer.toJson<double>(goal1Rm),
      'sortOrder': serializer.toJson<double>(sortOrder),
    };
  }

  ExerciseRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? name,
    double? startKg,
    double? goal1Rm,
    double? sortOrder,
  }) => ExerciseRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    name: name ?? this.name,
    startKg: startKg ?? this.startKg,
    goal1Rm: goal1Rm ?? this.goal1Rm,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ExerciseRow copyWithCompanion(ExercisesCompanion data) {
    return ExerciseRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      name: data.name.present ? data.name.value : this.name,
      startKg: data.startKg.present ? data.startKg.value : this.startKg,
      goal1Rm: data.goal1Rm.present ? data.goal1Rm.value : this.goal1Rm,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('name: $name, ')
          ..write('startKg: $startKg, ')
          ..write('goal1Rm: $goal1Rm, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    name,
    startKg,
    goal1Rm,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.name == this.name &&
          other.startKg == this.startKg &&
          other.goal1Rm == this.goal1Rm &&
          other.sortOrder == this.sortOrder);
}

class ExercisesCompanion extends UpdateCompanion<ExerciseRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> name;
  final Value<double> startKg;
  final Value<double> goal1Rm;
  final Value<double> sortOrder;
  final Value<int> rowid;
  const ExercisesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.name = const Value.absent(),
    this.startKg = const Value.absent(),
    this.goal1Rm = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExercisesCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String name,
    this.startKg = const Value.absent(),
    this.goal1Rm = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       name = Value(name);
  static Insertable<ExerciseRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? name,
    Expression<double>? startKg,
    Expression<double>? goal1Rm,
    Expression<double>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (name != null) 'name': name,
      if (startKg != null) 'start_kg': startKg,
      if (goal1Rm != null) 'goal1_rm': goal1Rm,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExercisesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? name,
    Value<double>? startKg,
    Value<double>? goal1Rm,
    Value<double>? sortOrder,
    Value<int>? rowid,
  }) {
    return ExercisesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      name: name ?? this.name,
      startKg: startKg ?? this.startKg,
      goal1Rm: goal1Rm ?? this.goal1Rm,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (startKg.present) {
      map['start_kg'] = Variable<double>(startKg.value);
    }
    if (goal1Rm.present) {
      map['goal1_rm'] = Variable<double>(goal1Rm.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<double>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('name: $name, ')
          ..write('startKg: $startKg, ')
          ..write('goal1Rm: $goal1Rm, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSessionsTable extends WorkoutSessions
    with TableInfo<$WorkoutSessionsTable, WorkoutSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _splitKeyMeta = const VerificationMeta(
    'splitKey',
  );
  @override
  late final GeneratedColumn<String> splitKey = GeneratedColumn<String>(
    'split_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _energyMeta = const VerificationMeta('energy');
  @override
  late final GeneratedColumn<int> energy = GeneratedColumn<int>(
    'energy',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    dateKey,
    splitKey,
    durationMinutes,
    energy,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('split_key')) {
      context.handle(
        _splitKeyMeta,
        splitKey.isAcceptableOrUnknown(data['split_key']!, _splitKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_splitKeyMeta);
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    }
    if (data.containsKey('energy')) {
      context.handle(
        _energyMeta,
        energy.isAcceptableOrUnknown(data['energy']!, _energyMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_key'],
      )!,
      splitKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}split_key'],
      )!,
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      )!,
      energy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}energy'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $WorkoutSessionsTable createAlias(String alias) {
    return $WorkoutSessionsTable(attachedDatabase, alias);
  }
}

class WorkoutSessionRow extends DataClass
    implements Insertable<WorkoutSessionRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String dateKey;
  final String splitKey;
  final int durationMinutes;
  final int? energy;
  final String? notes;
  const WorkoutSessionRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.dateKey,
    required this.splitKey,
    required this.durationMinutes,
    this.energy,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['date_key'] = Variable<String>(dateKey);
    map['split_key'] = Variable<String>(splitKey);
    map['duration_minutes'] = Variable<int>(durationMinutes);
    if (!nullToAbsent || energy != null) {
      map['energy'] = Variable<int>(energy);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  WorkoutSessionsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSessionsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      dateKey: Value(dateKey),
      splitKey: Value(splitKey),
      durationMinutes: Value(durationMinutes),
      energy: energy == null && nullToAbsent
          ? const Value.absent()
          : Value(energy),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory WorkoutSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSessionRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      splitKey: serializer.fromJson<String>(json['splitKey']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      energy: serializer.fromJson<int?>(json['energy']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'dateKey': serializer.toJson<String>(dateKey),
      'splitKey': serializer.toJson<String>(splitKey),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'energy': serializer.toJson<int?>(energy),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  WorkoutSessionRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? dateKey,
    String? splitKey,
    int? durationMinutes,
    Value<int?> energy = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => WorkoutSessionRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    dateKey: dateKey ?? this.dateKey,
    splitKey: splitKey ?? this.splitKey,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    energy: energy.present ? energy.value : this.energy,
    notes: notes.present ? notes.value : this.notes,
  );
  WorkoutSessionRow copyWithCompanion(WorkoutSessionsCompanion data) {
    return WorkoutSessionRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      splitKey: data.splitKey.present ? data.splitKey.value : this.splitKey,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      energy: data.energy.present ? data.energy.value : this.energy,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('dateKey: $dateKey, ')
          ..write('splitKey: $splitKey, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('energy: $energy, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    dateKey,
    splitKey,
    durationMinutes,
    energy,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSessionRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.dateKey == this.dateKey &&
          other.splitKey == this.splitKey &&
          other.durationMinutes == this.durationMinutes &&
          other.energy == this.energy &&
          other.notes == this.notes);
}

class WorkoutSessionsCompanion extends UpdateCompanion<WorkoutSessionRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> dateKey;
  final Value<String> splitKey;
  final Value<int> durationMinutes;
  final Value<int?> energy;
  final Value<String?> notes;
  final Value<int> rowid;
  const WorkoutSessionsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.splitKey = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.energy = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSessionsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String dateKey,
    required String splitKey,
    this.durationMinutes = const Value.absent(),
    this.energy = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       dateKey = Value(dateKey),
       splitKey = Value(splitKey);
  static Insertable<WorkoutSessionRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? dateKey,
    Expression<String>? splitKey,
    Expression<int>? durationMinutes,
    Expression<int>? energy,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (dateKey != null) 'date_key': dateKey,
      if (splitKey != null) 'split_key': splitKey,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (energy != null) 'energy': energy,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSessionsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? dateKey,
    Value<String>? splitKey,
    Value<int>? durationMinutes,
    Value<int?>? energy,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return WorkoutSessionsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      dateKey: dateKey ?? this.dateKey,
      splitKey: splitKey ?? this.splitKey,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      energy: energy ?? this.energy,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (splitKey.present) {
      map['split_key'] = Variable<String>(splitKey.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (energy.present) {
      map['energy'] = Variable<int>(energy.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('dateKey: $dateKey, ')
          ..write('splitKey: $splitKey, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('energy: $energy, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SetEntriesTable extends SetEntries
    with TableInfo<$SetEntriesTable, SetEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SetEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _workoutSessionIdMeta = const VerificationMeta(
    'workoutSessionId',
  );
  @override
  late final GeneratedColumn<String> workoutSessionId = GeneratedColumn<String>(
    'workout_session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workout_sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rpeMeta = const VerificationMeta('rpe');
  @override
  late final GeneratedColumn<double> rpe = GeneratedColumn<double>(
    'rpe',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<double> sortOrder = GeneratedColumn<double>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    workoutSessionId,
    exerciseId,
    weightKg,
    reps,
    rpe,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'set_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SetEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('workout_session_id')) {
      context.handle(
        _workoutSessionIdMeta,
        workoutSessionId.isAcceptableOrUnknown(
          data['workout_session_id']!,
          _workoutSessionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workoutSessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    } else if (isInserting) {
      context.missing(_weightKgMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('rpe')) {
      context.handle(
        _rpeMeta,
        rpe.isAcceptableOrUnknown(data['rpe']!, _rpeMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SetEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SetEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      workoutSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workout_session_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      rpe: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rpe'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $SetEntriesTable createAlias(String alias) {
    return $SetEntriesTable(attachedDatabase, alias);
  }
}

class SetEntryRow extends DataClass implements Insertable<SetEntryRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String workoutSessionId;
  final String exerciseId;
  final double weightKg;
  final int reps;
  final double? rpe;
  final double sortOrder;
  const SetEntryRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.workoutSessionId,
    required this.exerciseId,
    required this.weightKg,
    required this.reps,
    this.rpe,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['workout_session_id'] = Variable<String>(workoutSessionId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['weight_kg'] = Variable<double>(weightKg);
    map['reps'] = Variable<int>(reps);
    if (!nullToAbsent || rpe != null) {
      map['rpe'] = Variable<double>(rpe);
    }
    map['sort_order'] = Variable<double>(sortOrder);
    return map;
  }

  SetEntriesCompanion toCompanion(bool nullToAbsent) {
    return SetEntriesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      workoutSessionId: Value(workoutSessionId),
      exerciseId: Value(exerciseId),
      weightKg: Value(weightKg),
      reps: Value(reps),
      rpe: rpe == null && nullToAbsent ? const Value.absent() : Value(rpe),
      sortOrder: Value(sortOrder),
    );
  }

  factory SetEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SetEntryRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      workoutSessionId: serializer.fromJson<String>(json['workoutSessionId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      weightKg: serializer.fromJson<double>(json['weightKg']),
      reps: serializer.fromJson<int>(json['reps']),
      rpe: serializer.fromJson<double?>(json['rpe']),
      sortOrder: serializer.fromJson<double>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'workoutSessionId': serializer.toJson<String>(workoutSessionId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'weightKg': serializer.toJson<double>(weightKg),
      'reps': serializer.toJson<int>(reps),
      'rpe': serializer.toJson<double?>(rpe),
      'sortOrder': serializer.toJson<double>(sortOrder),
    };
  }

  SetEntryRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? workoutSessionId,
    String? exerciseId,
    double? weightKg,
    int? reps,
    Value<double?> rpe = const Value.absent(),
    double? sortOrder,
  }) => SetEntryRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    workoutSessionId: workoutSessionId ?? this.workoutSessionId,
    exerciseId: exerciseId ?? this.exerciseId,
    weightKg: weightKg ?? this.weightKg,
    reps: reps ?? this.reps,
    rpe: rpe.present ? rpe.value : this.rpe,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  SetEntryRow copyWithCompanion(SetEntriesCompanion data) {
    return SetEntryRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      workoutSessionId: data.workoutSessionId.present
          ? data.workoutSessionId.value
          : this.workoutSessionId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      reps: data.reps.present ? data.reps.value : this.reps,
      rpe: data.rpe.present ? data.rpe.value : this.rpe,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SetEntryRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('workoutSessionId: $workoutSessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('weightKg: $weightKg, ')
          ..write('reps: $reps, ')
          ..write('rpe: $rpe, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    workoutSessionId,
    exerciseId,
    weightKg,
    reps,
    rpe,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetEntryRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.workoutSessionId == this.workoutSessionId &&
          other.exerciseId == this.exerciseId &&
          other.weightKg == this.weightKg &&
          other.reps == this.reps &&
          other.rpe == this.rpe &&
          other.sortOrder == this.sortOrder);
}

class SetEntriesCompanion extends UpdateCompanion<SetEntryRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> workoutSessionId;
  final Value<String> exerciseId;
  final Value<double> weightKg;
  final Value<int> reps;
  final Value<double?> rpe;
  final Value<double> sortOrder;
  final Value<int> rowid;
  const SetEntriesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.workoutSessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.reps = const Value.absent(),
    this.rpe = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SetEntriesCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String workoutSessionId,
    required String exerciseId,
    required double weightKg,
    required int reps,
    this.rpe = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       workoutSessionId = Value(workoutSessionId),
       exerciseId = Value(exerciseId),
       weightKg = Value(weightKg),
       reps = Value(reps);
  static Insertable<SetEntryRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? workoutSessionId,
    Expression<String>? exerciseId,
    Expression<double>? weightKg,
    Expression<int>? reps,
    Expression<double>? rpe,
    Expression<double>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (workoutSessionId != null) 'workout_session_id': workoutSessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (weightKg != null) 'weight_kg': weightKg,
      if (reps != null) 'reps': reps,
      if (rpe != null) 'rpe': rpe,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SetEntriesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? workoutSessionId,
    Value<String>? exerciseId,
    Value<double>? weightKg,
    Value<int>? reps,
    Value<double?>? rpe,
    Value<double>? sortOrder,
    Value<int>? rowid,
  }) {
    return SetEntriesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      workoutSessionId: workoutSessionId ?? this.workoutSessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      weightKg: weightKg ?? this.weightKg,
      reps: reps ?? this.reps,
      rpe: rpe ?? this.rpe,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (workoutSessionId.present) {
      map['workout_session_id'] = Variable<String>(workoutSessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (rpe.present) {
      map['rpe'] = Variable<double>(rpe.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<double>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SetEntriesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('workoutSessionId: $workoutSessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('weightKg: $weightKg, ')
          ..write('reps: $reps, ')
          ..write('rpe: $rpe, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExamGoalsTable extends ExamGoals
    with TableInfo<$ExamGoalsTable, ExamGoalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExamGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _examNameMeta = const VerificationMeta(
    'examName',
  );
  @override
  late final GeneratedColumn<String> examName = GeneratedColumn<String>(
    'exam_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examDateMeta = const VerificationMeta(
    'examDate',
  );
  @override
  late final GeneratedColumn<String> examDate = GeneratedColumn<String>(
    'exam_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dailyStudyHoursGoalMeta =
      const VerificationMeta('dailyStudyHoursGoal');
  @override
  late final GeneratedColumn<double> dailyStudyHoursGoal =
      GeneratedColumn<double>(
        'daily_study_hours_goal',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(8.0),
      );
  static const VerificationMeta _nightStudyHoursGoalMeta =
      const VerificationMeta('nightStudyHoursGoal');
  @override
  late final GeneratedColumn<double> nightStudyHoursGoal =
      GeneratedColumn<double>(
        'night_study_hours_goal',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(3.5),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    examName,
    examDate,
    dailyStudyHoursGoal,
    nightStudyHoursGoal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exam_goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExamGoalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('exam_name')) {
      context.handle(
        _examNameMeta,
        examName.isAcceptableOrUnknown(data['exam_name']!, _examNameMeta),
      );
    } else if (isInserting) {
      context.missing(_examNameMeta);
    }
    if (data.containsKey('exam_date')) {
      context.handle(
        _examDateMeta,
        examDate.isAcceptableOrUnknown(data['exam_date']!, _examDateMeta),
      );
    } else if (isInserting) {
      context.missing(_examDateMeta);
    }
    if (data.containsKey('daily_study_hours_goal')) {
      context.handle(
        _dailyStudyHoursGoalMeta,
        dailyStudyHoursGoal.isAcceptableOrUnknown(
          data['daily_study_hours_goal']!,
          _dailyStudyHoursGoalMeta,
        ),
      );
    }
    if (data.containsKey('night_study_hours_goal')) {
      context.handle(
        _nightStudyHoursGoalMeta,
        nightStudyHoursGoal.isAcceptableOrUnknown(
          data['night_study_hours_goal']!,
          _nightStudyHoursGoalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExamGoalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExamGoalRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      examName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exam_name'],
      )!,
      examDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exam_date'],
      )!,
      dailyStudyHoursGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daily_study_hours_goal'],
      )!,
      nightStudyHoursGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}night_study_hours_goal'],
      )!,
    );
  }

  @override
  $ExamGoalsTable createAlias(String alias) {
    return $ExamGoalsTable(attachedDatabase, alias);
  }
}

class ExamGoalRow extends DataClass implements Insertable<ExamGoalRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String examName;
  final String examDate;
  final double dailyStudyHoursGoal;
  final double nightStudyHoursGoal;
  const ExamGoalRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.examName,
    required this.examDate,
    required this.dailyStudyHoursGoal,
    required this.nightStudyHoursGoal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['exam_name'] = Variable<String>(examName);
    map['exam_date'] = Variable<String>(examDate);
    map['daily_study_hours_goal'] = Variable<double>(dailyStudyHoursGoal);
    map['night_study_hours_goal'] = Variable<double>(nightStudyHoursGoal);
    return map;
  }

  ExamGoalsCompanion toCompanion(bool nullToAbsent) {
    return ExamGoalsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      examName: Value(examName),
      examDate: Value(examDate),
      dailyStudyHoursGoal: Value(dailyStudyHoursGoal),
      nightStudyHoursGoal: Value(nightStudyHoursGoal),
    );
  }

  factory ExamGoalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExamGoalRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      examName: serializer.fromJson<String>(json['examName']),
      examDate: serializer.fromJson<String>(json['examDate']),
      dailyStudyHoursGoal: serializer.fromJson<double>(
        json['dailyStudyHoursGoal'],
      ),
      nightStudyHoursGoal: serializer.fromJson<double>(
        json['nightStudyHoursGoal'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'examName': serializer.toJson<String>(examName),
      'examDate': serializer.toJson<String>(examDate),
      'dailyStudyHoursGoal': serializer.toJson<double>(dailyStudyHoursGoal),
      'nightStudyHoursGoal': serializer.toJson<double>(nightStudyHoursGoal),
    };
  }

  ExamGoalRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? examName,
    String? examDate,
    double? dailyStudyHoursGoal,
    double? nightStudyHoursGoal,
  }) => ExamGoalRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    examName: examName ?? this.examName,
    examDate: examDate ?? this.examDate,
    dailyStudyHoursGoal: dailyStudyHoursGoal ?? this.dailyStudyHoursGoal,
    nightStudyHoursGoal: nightStudyHoursGoal ?? this.nightStudyHoursGoal,
  );
  ExamGoalRow copyWithCompanion(ExamGoalsCompanion data) {
    return ExamGoalRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      examName: data.examName.present ? data.examName.value : this.examName,
      examDate: data.examDate.present ? data.examDate.value : this.examDate,
      dailyStudyHoursGoal: data.dailyStudyHoursGoal.present
          ? data.dailyStudyHoursGoal.value
          : this.dailyStudyHoursGoal,
      nightStudyHoursGoal: data.nightStudyHoursGoal.present
          ? data.nightStudyHoursGoal.value
          : this.nightStudyHoursGoal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExamGoalRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('examName: $examName, ')
          ..write('examDate: $examDate, ')
          ..write('dailyStudyHoursGoal: $dailyStudyHoursGoal, ')
          ..write('nightStudyHoursGoal: $nightStudyHoursGoal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    examName,
    examDate,
    dailyStudyHoursGoal,
    nightStudyHoursGoal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExamGoalRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.examName == this.examName &&
          other.examDate == this.examDate &&
          other.dailyStudyHoursGoal == this.dailyStudyHoursGoal &&
          other.nightStudyHoursGoal == this.nightStudyHoursGoal);
}

class ExamGoalsCompanion extends UpdateCompanion<ExamGoalRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> examName;
  final Value<String> examDate;
  final Value<double> dailyStudyHoursGoal;
  final Value<double> nightStudyHoursGoal;
  final Value<int> rowid;
  const ExamGoalsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.examName = const Value.absent(),
    this.examDate = const Value.absent(),
    this.dailyStudyHoursGoal = const Value.absent(),
    this.nightStudyHoursGoal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExamGoalsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String examName,
    required String examDate,
    this.dailyStudyHoursGoal = const Value.absent(),
    this.nightStudyHoursGoal = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       examName = Value(examName),
       examDate = Value(examDate);
  static Insertable<ExamGoalRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? examName,
    Expression<String>? examDate,
    Expression<double>? dailyStudyHoursGoal,
    Expression<double>? nightStudyHoursGoal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (examName != null) 'exam_name': examName,
      if (examDate != null) 'exam_date': examDate,
      if (dailyStudyHoursGoal != null)
        'daily_study_hours_goal': dailyStudyHoursGoal,
      if (nightStudyHoursGoal != null)
        'night_study_hours_goal': nightStudyHoursGoal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExamGoalsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? examName,
    Value<String>? examDate,
    Value<double>? dailyStudyHoursGoal,
    Value<double>? nightStudyHoursGoal,
    Value<int>? rowid,
  }) {
    return ExamGoalsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      examName: examName ?? this.examName,
      examDate: examDate ?? this.examDate,
      dailyStudyHoursGoal: dailyStudyHoursGoal ?? this.dailyStudyHoursGoal,
      nightStudyHoursGoal: nightStudyHoursGoal ?? this.nightStudyHoursGoal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (examName.present) {
      map['exam_name'] = Variable<String>(examName.value);
    }
    if (examDate.present) {
      map['exam_date'] = Variable<String>(examDate.value);
    }
    if (dailyStudyHoursGoal.present) {
      map['daily_study_hours_goal'] = Variable<double>(
        dailyStudyHoursGoal.value,
      );
    }
    if (nightStudyHoursGoal.present) {
      map['night_study_hours_goal'] = Variable<double>(
        nightStudyHoursGoal.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExamGoalsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('examName: $examName, ')
          ..write('examDate: $examDate, ')
          ..write('dailyStudyHoursGoal: $dailyStudyHoursGoal, ')
          ..write('nightStudyHoursGoal: $nightStudyHoursGoal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExamPhasesTable extends ExamPhases
    with TableInfo<$ExamPhasesTable, ExamPhaseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExamPhasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _examGoalIdMeta = const VerificationMeta(
    'examGoalId',
  );
  @override
  late final GeneratedColumn<String> examGoalId = GeneratedColumn<String>(
    'exam_goal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exam_goals (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetPresetJsonMeta = const VerificationMeta(
    'targetPresetJson',
  );
  @override
  late final GeneratedColumn<String> targetPresetJson = GeneratedColumn<String>(
    'target_preset_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    examGoalId,
    name,
    startDate,
    endDate,
    targetPresetJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exam_phases';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExamPhaseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('exam_goal_id')) {
      context.handle(
        _examGoalIdMeta,
        examGoalId.isAcceptableOrUnknown(
          data['exam_goal_id']!,
          _examGoalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_examGoalIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('target_preset_json')) {
      context.handle(
        _targetPresetJsonMeta,
        targetPresetJson.isAcceptableOrUnknown(
          data['target_preset_json']!,
          _targetPresetJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExamPhaseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExamPhaseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      examGoalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exam_goal_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      )!,
      targetPresetJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_preset_json'],
      ),
    );
  }

  @override
  $ExamPhasesTable createAlias(String alias) {
    return $ExamPhasesTable(attachedDatabase, alias);
  }
}

class ExamPhaseRow extends DataClass implements Insertable<ExamPhaseRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String examGoalId;
  final String name;
  final String startDate;
  final String endDate;
  final String? targetPresetJson;
  const ExamPhaseRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.examGoalId,
    required this.name,
    required this.startDate,
    required this.endDate,
    this.targetPresetJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['exam_goal_id'] = Variable<String>(examGoalId);
    map['name'] = Variable<String>(name);
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    if (!nullToAbsent || targetPresetJson != null) {
      map['target_preset_json'] = Variable<String>(targetPresetJson);
    }
    return map;
  }

  ExamPhasesCompanion toCompanion(bool nullToAbsent) {
    return ExamPhasesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      examGoalId: Value(examGoalId),
      name: Value(name),
      startDate: Value(startDate),
      endDate: Value(endDate),
      targetPresetJson: targetPresetJson == null && nullToAbsent
          ? const Value.absent()
          : Value(targetPresetJson),
    );
  }

  factory ExamPhaseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExamPhaseRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      examGoalId: serializer.fromJson<String>(json['examGoalId']),
      name: serializer.fromJson<String>(json['name']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String>(json['endDate']),
      targetPresetJson: serializer.fromJson<String?>(json['targetPresetJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'examGoalId': serializer.toJson<String>(examGoalId),
      'name': serializer.toJson<String>(name),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String>(endDate),
      'targetPresetJson': serializer.toJson<String?>(targetPresetJson),
    };
  }

  ExamPhaseRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? examGoalId,
    String? name,
    String? startDate,
    String? endDate,
    Value<String?> targetPresetJson = const Value.absent(),
  }) => ExamPhaseRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    examGoalId: examGoalId ?? this.examGoalId,
    name: name ?? this.name,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    targetPresetJson: targetPresetJson.present
        ? targetPresetJson.value
        : this.targetPresetJson,
  );
  ExamPhaseRow copyWithCompanion(ExamPhasesCompanion data) {
    return ExamPhaseRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      examGoalId: data.examGoalId.present
          ? data.examGoalId.value
          : this.examGoalId,
      name: data.name.present ? data.name.value : this.name,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      targetPresetJson: data.targetPresetJson.present
          ? data.targetPresetJson.value
          : this.targetPresetJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExamPhaseRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('examGoalId: $examGoalId, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('targetPresetJson: $targetPresetJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    examGoalId,
    name,
    startDate,
    endDate,
    targetPresetJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExamPhaseRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.examGoalId == this.examGoalId &&
          other.name == this.name &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.targetPresetJson == this.targetPresetJson);
}

class ExamPhasesCompanion extends UpdateCompanion<ExamPhaseRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> examGoalId;
  final Value<String> name;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<String?> targetPresetJson;
  final Value<int> rowid;
  const ExamPhasesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.examGoalId = const Value.absent(),
    this.name = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.targetPresetJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExamPhasesCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String examGoalId,
    required String name,
    required String startDate,
    required String endDate,
    this.targetPresetJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       examGoalId = Value(examGoalId),
       name = Value(name),
       startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<ExamPhaseRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? examGoalId,
    Expression<String>? name,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? targetPresetJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (examGoalId != null) 'exam_goal_id': examGoalId,
      if (name != null) 'name': name,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (targetPresetJson != null) 'target_preset_json': targetPresetJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExamPhasesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? examGoalId,
    Value<String>? name,
    Value<String>? startDate,
    Value<String>? endDate,
    Value<String?>? targetPresetJson,
    Value<int>? rowid,
  }) {
    return ExamPhasesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      examGoalId: examGoalId ?? this.examGoalId,
      name: name ?? this.name,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      targetPresetJson: targetPresetJson ?? this.targetPresetJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (examGoalId.present) {
      map['exam_goal_id'] = Variable<String>(examGoalId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (targetPresetJson.present) {
      map['target_preset_json'] = Variable<String>(targetPresetJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExamPhasesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('examGoalId: $examGoalId, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('targetPresetJson: $targetPresetJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TimeBlocksTable extends TimeBlocks
    with TableInfo<$TimeBlocksTable, TimeBlockRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimeBlocksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _startMinutesMeta = const VerificationMeta(
    'startMinutes',
  );
  @override
  late final GeneratedColumn<int> startMinutes = GeneratedColumn<int>(
    'start_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMinutesMeta = const VerificationMeta(
    'endMinutes',
  );
  @override
  late final GeneratedColumn<int> endMinutes = GeneratedColumn<int>(
    'end_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ruleTextMeta = const VerificationMeta(
    'ruleText',
  );
  @override
  late final GeneratedColumn<String> ruleText = GeneratedColumn<String>(
    'rule_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedHabitIdMeta = const VerificationMeta(
    'linkedHabitId',
  );
  @override
  late final GeneratedColumn<String> linkedHabitId = GeneratedColumn<String>(
    'linked_habit_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES habits (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _daysMaskMeta = const VerificationMeta(
    'daysMask',
  );
  @override
  late final GeneratedColumn<int> daysMask = GeneratedColumn<int>(
    'days_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(127),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<double> sortOrder = GeneratedColumn<double>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    startMinutes,
    endMinutes,
    title,
    ruleText,
    linkedHabitId,
    daysMask,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'time_blocks';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimeBlockRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('start_minutes')) {
      context.handle(
        _startMinutesMeta,
        startMinutes.isAcceptableOrUnknown(
          data['start_minutes']!,
          _startMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startMinutesMeta);
    }
    if (data.containsKey('end_minutes')) {
      context.handle(
        _endMinutesMeta,
        endMinutes.isAcceptableOrUnknown(data['end_minutes']!, _endMinutesMeta),
      );
    } else if (isInserting) {
      context.missing(_endMinutesMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('rule_text')) {
      context.handle(
        _ruleTextMeta,
        ruleText.isAcceptableOrUnknown(data['rule_text']!, _ruleTextMeta),
      );
    }
    if (data.containsKey('linked_habit_id')) {
      context.handle(
        _linkedHabitIdMeta,
        linkedHabitId.isAcceptableOrUnknown(
          data['linked_habit_id']!,
          _linkedHabitIdMeta,
        ),
      );
    }
    if (data.containsKey('days_mask')) {
      context.handle(
        _daysMaskMeta,
        daysMask.isAcceptableOrUnknown(data['days_mask']!, _daysMaskMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TimeBlockRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimeBlockRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      startMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minutes'],
      )!,
      endMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_minutes'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      ruleText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rule_text'],
      ),
      linkedHabitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_habit_id'],
      ),
      daysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_mask'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $TimeBlocksTable createAlias(String alias) {
    return $TimeBlocksTable(attachedDatabase, alias);
  }
}

class TimeBlockRow extends DataClass implements Insertable<TimeBlockRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final int startMinutes;
  final int endMinutes;
  final String title;
  final String? ruleText;
  final String? linkedHabitId;
  final int daysMask;
  final double sortOrder;
  const TimeBlockRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.startMinutes,
    required this.endMinutes,
    required this.title,
    this.ruleText,
    this.linkedHabitId,
    required this.daysMask,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['start_minutes'] = Variable<int>(startMinutes);
    map['end_minutes'] = Variable<int>(endMinutes);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || ruleText != null) {
      map['rule_text'] = Variable<String>(ruleText);
    }
    if (!nullToAbsent || linkedHabitId != null) {
      map['linked_habit_id'] = Variable<String>(linkedHabitId);
    }
    map['days_mask'] = Variable<int>(daysMask);
    map['sort_order'] = Variable<double>(sortOrder);
    return map;
  }

  TimeBlocksCompanion toCompanion(bool nullToAbsent) {
    return TimeBlocksCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      startMinutes: Value(startMinutes),
      endMinutes: Value(endMinutes),
      title: Value(title),
      ruleText: ruleText == null && nullToAbsent
          ? const Value.absent()
          : Value(ruleText),
      linkedHabitId: linkedHabitId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedHabitId),
      daysMask: Value(daysMask),
      sortOrder: Value(sortOrder),
    );
  }

  factory TimeBlockRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimeBlockRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      startMinutes: serializer.fromJson<int>(json['startMinutes']),
      endMinutes: serializer.fromJson<int>(json['endMinutes']),
      title: serializer.fromJson<String>(json['title']),
      ruleText: serializer.fromJson<String?>(json['ruleText']),
      linkedHabitId: serializer.fromJson<String?>(json['linkedHabitId']),
      daysMask: serializer.fromJson<int>(json['daysMask']),
      sortOrder: serializer.fromJson<double>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'startMinutes': serializer.toJson<int>(startMinutes),
      'endMinutes': serializer.toJson<int>(endMinutes),
      'title': serializer.toJson<String>(title),
      'ruleText': serializer.toJson<String?>(ruleText),
      'linkedHabitId': serializer.toJson<String?>(linkedHabitId),
      'daysMask': serializer.toJson<int>(daysMask),
      'sortOrder': serializer.toJson<double>(sortOrder),
    };
  }

  TimeBlockRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    int? startMinutes,
    int? endMinutes,
    String? title,
    Value<String?> ruleText = const Value.absent(),
    Value<String?> linkedHabitId = const Value.absent(),
    int? daysMask,
    double? sortOrder,
  }) => TimeBlockRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    startMinutes: startMinutes ?? this.startMinutes,
    endMinutes: endMinutes ?? this.endMinutes,
    title: title ?? this.title,
    ruleText: ruleText.present ? ruleText.value : this.ruleText,
    linkedHabitId: linkedHabitId.present
        ? linkedHabitId.value
        : this.linkedHabitId,
    daysMask: daysMask ?? this.daysMask,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  TimeBlockRow copyWithCompanion(TimeBlocksCompanion data) {
    return TimeBlockRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      startMinutes: data.startMinutes.present
          ? data.startMinutes.value
          : this.startMinutes,
      endMinutes: data.endMinutes.present
          ? data.endMinutes.value
          : this.endMinutes,
      title: data.title.present ? data.title.value : this.title,
      ruleText: data.ruleText.present ? data.ruleText.value : this.ruleText,
      linkedHabitId: data.linkedHabitId.present
          ? data.linkedHabitId.value
          : this.linkedHabitId,
      daysMask: data.daysMask.present ? data.daysMask.value : this.daysMask,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimeBlockRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('startMinutes: $startMinutes, ')
          ..write('endMinutes: $endMinutes, ')
          ..write('title: $title, ')
          ..write('ruleText: $ruleText, ')
          ..write('linkedHabitId: $linkedHabitId, ')
          ..write('daysMask: $daysMask, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    startMinutes,
    endMinutes,
    title,
    ruleText,
    linkedHabitId,
    daysMask,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimeBlockRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.startMinutes == this.startMinutes &&
          other.endMinutes == this.endMinutes &&
          other.title == this.title &&
          other.ruleText == this.ruleText &&
          other.linkedHabitId == this.linkedHabitId &&
          other.daysMask == this.daysMask &&
          other.sortOrder == this.sortOrder);
}

class TimeBlocksCompanion extends UpdateCompanion<TimeBlockRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<int> startMinutes;
  final Value<int> endMinutes;
  final Value<String> title;
  final Value<String?> ruleText;
  final Value<String?> linkedHabitId;
  final Value<int> daysMask;
  final Value<double> sortOrder;
  final Value<int> rowid;
  const TimeBlocksCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.startMinutes = const Value.absent(),
    this.endMinutes = const Value.absent(),
    this.title = const Value.absent(),
    this.ruleText = const Value.absent(),
    this.linkedHabitId = const Value.absent(),
    this.daysMask = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TimeBlocksCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required int startMinutes,
    required int endMinutes,
    required String title,
    this.ruleText = const Value.absent(),
    this.linkedHabitId = const Value.absent(),
    this.daysMask = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       startMinutes = Value(startMinutes),
       endMinutes = Value(endMinutes),
       title = Value(title);
  static Insertable<TimeBlockRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<int>? startMinutes,
    Expression<int>? endMinutes,
    Expression<String>? title,
    Expression<String>? ruleText,
    Expression<String>? linkedHabitId,
    Expression<int>? daysMask,
    Expression<double>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (startMinutes != null) 'start_minutes': startMinutes,
      if (endMinutes != null) 'end_minutes': endMinutes,
      if (title != null) 'title': title,
      if (ruleText != null) 'rule_text': ruleText,
      if (linkedHabitId != null) 'linked_habit_id': linkedHabitId,
      if (daysMask != null) 'days_mask': daysMask,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TimeBlocksCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<int>? startMinutes,
    Value<int>? endMinutes,
    Value<String>? title,
    Value<String?>? ruleText,
    Value<String?>? linkedHabitId,
    Value<int>? daysMask,
    Value<double>? sortOrder,
    Value<int>? rowid,
  }) {
    return TimeBlocksCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      startMinutes: startMinutes ?? this.startMinutes,
      endMinutes: endMinutes ?? this.endMinutes,
      title: title ?? this.title,
      ruleText: ruleText ?? this.ruleText,
      linkedHabitId: linkedHabitId ?? this.linkedHabitId,
      daysMask: daysMask ?? this.daysMask,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (startMinutes.present) {
      map['start_minutes'] = Variable<int>(startMinutes.value);
    }
    if (endMinutes.present) {
      map['end_minutes'] = Variable<int>(endMinutes.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (ruleText.present) {
      map['rule_text'] = Variable<String>(ruleText.value);
    }
    if (linkedHabitId.present) {
      map['linked_habit_id'] = Variable<String>(linkedHabitId.value);
    }
    if (daysMask.present) {
      map['days_mask'] = Variable<int>(daysMask.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<double>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimeBlocksCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('startMinutes: $startMinutes, ')
          ..write('endMinutes: $endMinutes, ')
          ..write('title: $title, ')
          ..write('ruleText: $ruleText, ')
          ..write('linkedHabitId: $linkedHabitId, ')
          ..write('daysMask: $daysMask, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PeriodReviewsTable extends PeriodReviews
    with TableInfo<$PeriodReviewsTable, PeriodReviewRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeriodReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<ReviewPeriodType, String>
  periodType = GeneratedColumn<String>(
    'period_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('weekly'),
  ).withConverter<ReviewPeriodType>($PeriodReviewsTable.$converterperiodType);
  static const VerificationMeta _periodKeyMeta = const VerificationMeta(
    'periodKey',
  );
  @override
  late final GeneratedColumn<String> periodKey = GeneratedColumn<String>(
    'period_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _winsMeta = const VerificationMeta('wins');
  @override
  late final GeneratedColumn<String> wins = GeneratedColumn<String>(
    'wins',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _leaksMeta = const VerificationMeta('leaks');
  @override
  late final GeneratedColumn<String> leaks = GeneratedColumn<String>(
    'leaks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextFocusMeta = const VerificationMeta(
    'nextFocus',
  );
  @override
  late final GeneratedColumn<String> nextFocus = GeneratedColumn<String>(
    'next_focus',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    periodType,
    periodKey,
    wins,
    leaks,
    nextFocus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'period_reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<PeriodReviewRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('period_key')) {
      context.handle(
        _periodKeyMeta,
        periodKey.isAcceptableOrUnknown(data['period_key']!, _periodKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_periodKeyMeta);
    }
    if (data.containsKey('wins')) {
      context.handle(
        _winsMeta,
        wins.isAcceptableOrUnknown(data['wins']!, _winsMeta),
      );
    }
    if (data.containsKey('leaks')) {
      context.handle(
        _leaksMeta,
        leaks.isAcceptableOrUnknown(data['leaks']!, _leaksMeta),
      );
    }
    if (data.containsKey('next_focus')) {
      context.handle(
        _nextFocusMeta,
        nextFocus.isAcceptableOrUnknown(data['next_focus']!, _nextFocusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PeriodReviewRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeriodReviewRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      periodType: $PeriodReviewsTable.$converterperiodType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}period_type'],
        )!,
      ),
      periodKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_key'],
      )!,
      wins: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wins'],
      ),
      leaks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}leaks'],
      ),
      nextFocus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_focus'],
      ),
    );
  }

  @override
  $PeriodReviewsTable createAlias(String alias) {
    return $PeriodReviewsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ReviewPeriodType, String, String>
  $converterperiodType = const EnumNameConverter<ReviewPeriodType>(
    ReviewPeriodType.values,
  );
}

class PeriodReviewRow extends DataClass implements Insertable<PeriodReviewRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final ReviewPeriodType periodType;
  final String periodKey;
  final String? wins;
  final String? leaks;
  final String? nextFocus;
  const PeriodReviewRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.periodType,
    required this.periodKey,
    this.wins,
    this.leaks,
    this.nextFocus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    {
      map['period_type'] = Variable<String>(
        $PeriodReviewsTable.$converterperiodType.toSql(periodType),
      );
    }
    map['period_key'] = Variable<String>(periodKey);
    if (!nullToAbsent || wins != null) {
      map['wins'] = Variable<String>(wins);
    }
    if (!nullToAbsent || leaks != null) {
      map['leaks'] = Variable<String>(leaks);
    }
    if (!nullToAbsent || nextFocus != null) {
      map['next_focus'] = Variable<String>(nextFocus);
    }
    return map;
  }

  PeriodReviewsCompanion toCompanion(bool nullToAbsent) {
    return PeriodReviewsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      periodType: Value(periodType),
      periodKey: Value(periodKey),
      wins: wins == null && nullToAbsent ? const Value.absent() : Value(wins),
      leaks: leaks == null && nullToAbsent
          ? const Value.absent()
          : Value(leaks),
      nextFocus: nextFocus == null && nullToAbsent
          ? const Value.absent()
          : Value(nextFocus),
    );
  }

  factory PeriodReviewRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PeriodReviewRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      periodType: $PeriodReviewsTable.$converterperiodType.fromJson(
        serializer.fromJson<String>(json['periodType']),
      ),
      periodKey: serializer.fromJson<String>(json['periodKey']),
      wins: serializer.fromJson<String?>(json['wins']),
      leaks: serializer.fromJson<String?>(json['leaks']),
      nextFocus: serializer.fromJson<String?>(json['nextFocus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'periodType': serializer.toJson<String>(
        $PeriodReviewsTable.$converterperiodType.toJson(periodType),
      ),
      'periodKey': serializer.toJson<String>(periodKey),
      'wins': serializer.toJson<String?>(wins),
      'leaks': serializer.toJson<String?>(leaks),
      'nextFocus': serializer.toJson<String?>(nextFocus),
    };
  }

  PeriodReviewRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    ReviewPeriodType? periodType,
    String? periodKey,
    Value<String?> wins = const Value.absent(),
    Value<String?> leaks = const Value.absent(),
    Value<String?> nextFocus = const Value.absent(),
  }) => PeriodReviewRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    periodType: periodType ?? this.periodType,
    periodKey: periodKey ?? this.periodKey,
    wins: wins.present ? wins.value : this.wins,
    leaks: leaks.present ? leaks.value : this.leaks,
    nextFocus: nextFocus.present ? nextFocus.value : this.nextFocus,
  );
  PeriodReviewRow copyWithCompanion(PeriodReviewsCompanion data) {
    return PeriodReviewRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      periodType: data.periodType.present
          ? data.periodType.value
          : this.periodType,
      periodKey: data.periodKey.present ? data.periodKey.value : this.periodKey,
      wins: data.wins.present ? data.wins.value : this.wins,
      leaks: data.leaks.present ? data.leaks.value : this.leaks,
      nextFocus: data.nextFocus.present ? data.nextFocus.value : this.nextFocus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PeriodReviewRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('periodType: $periodType, ')
          ..write('periodKey: $periodKey, ')
          ..write('wins: $wins, ')
          ..write('leaks: $leaks, ')
          ..write('nextFocus: $nextFocus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    periodType,
    periodKey,
    wins,
    leaks,
    nextFocus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PeriodReviewRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.periodType == this.periodType &&
          other.periodKey == this.periodKey &&
          other.wins == this.wins &&
          other.leaks == this.leaks &&
          other.nextFocus == this.nextFocus);
}

class PeriodReviewsCompanion extends UpdateCompanion<PeriodReviewRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<ReviewPeriodType> periodType;
  final Value<String> periodKey;
  final Value<String?> wins;
  final Value<String?> leaks;
  final Value<String?> nextFocus;
  final Value<int> rowid;
  const PeriodReviewsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.periodType = const Value.absent(),
    this.periodKey = const Value.absent(),
    this.wins = const Value.absent(),
    this.leaks = const Value.absent(),
    this.nextFocus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PeriodReviewsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    this.periodType = const Value.absent(),
    required String periodKey,
    this.wins = const Value.absent(),
    this.leaks = const Value.absent(),
    this.nextFocus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       periodKey = Value(periodKey);
  static Insertable<PeriodReviewRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? periodType,
    Expression<String>? periodKey,
    Expression<String>? wins,
    Expression<String>? leaks,
    Expression<String>? nextFocus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (periodType != null) 'period_type': periodType,
      if (periodKey != null) 'period_key': periodKey,
      if (wins != null) 'wins': wins,
      if (leaks != null) 'leaks': leaks,
      if (nextFocus != null) 'next_focus': nextFocus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PeriodReviewsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<ReviewPeriodType>? periodType,
    Value<String>? periodKey,
    Value<String?>? wins,
    Value<String?>? leaks,
    Value<String?>? nextFocus,
    Value<int>? rowid,
  }) {
    return PeriodReviewsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      periodType: periodType ?? this.periodType,
      periodKey: periodKey ?? this.periodKey,
      wins: wins ?? this.wins,
      leaks: leaks ?? this.leaks,
      nextFocus: nextFocus ?? this.nextFocus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (periodType.present) {
      map['period_type'] = Variable<String>(
        $PeriodReviewsTable.$converterperiodType.toSql(periodType.value),
      );
    }
    if (periodKey.present) {
      map['period_key'] = Variable<String>(periodKey.value);
    }
    if (wins.present) {
      map['wins'] = Variable<String>(wins.value);
    }
    if (leaks.present) {
      map['leaks'] = Variable<String>(leaks.value);
    }
    if (nextFocus.present) {
      map['next_focus'] = Variable<String>(nextFocus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeriodReviewsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('periodType: $periodType, ')
          ..write('periodKey: $periodKey, ')
          ..write('wins: $wins, ')
          ..write('leaks: $leaks, ')
          ..write('nextFocus: $nextFocus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HabitTemplatesTable extends HabitTemplates
    with TableInfo<$HabitTemplatesTable, HabitTemplateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDirtyMeta = const VerificationMeta(
    'isDirty',
  );
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
    'is_dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    name,
    payloadJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habit_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<HabitTemplateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(
        _isDirtyMeta,
        isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HabitTemplateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HabitTemplateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      isDirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dirty'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
    );
  }

  @override
  $HabitTemplatesTable createAlias(String alias) {
    return $HabitTemplatesTable(attachedDatabase, alias);
  }
}

class HabitTemplateRow extends DataClass
    implements Insertable<HabitTemplateRow> {
  final String id;
  final int updatedAt;
  final int? deletedAt;
  final String deviceId;

  /// Local-only dirty flag; never serialized to Firestore.
  final bool isDirty;
  final String name;
  final String payloadJson;
  const HabitTemplateRow({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    required this.isDirty,
    required this.name,
    required this.payloadJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['name'] = Variable<String>(name);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  HabitTemplatesCompanion toCompanion(bool nullToAbsent) {
    return HabitTemplatesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      isDirty: Value(isDirty),
      name: Value(name),
      payloadJson: Value(payloadJson),
    );
  }

  factory HabitTemplateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HabitTemplateRow(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      name: serializer.fromJson<String>(json['name']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'isDirty': serializer.toJson<bool>(isDirty),
      'name': serializer.toJson<String>(name),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  HabitTemplateRow copyWith({
    String? id,
    int? updatedAt,
    Value<int?> deletedAt = const Value.absent(),
    String? deviceId,
    bool? isDirty,
    String? name,
    String? payloadJson,
  }) => HabitTemplateRow(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    isDirty: isDirty ?? this.isDirty,
    name: name ?? this.name,
    payloadJson: payloadJson ?? this.payloadJson,
  );
  HabitTemplateRow copyWithCompanion(HabitTemplatesCompanion data) {
    return HabitTemplateRow(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      name: data.name.present ? data.name.value : this.name,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HabitTemplateRow(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('name: $name, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    deviceId,
    isDirty,
    name,
    payloadJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HabitTemplateRow &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.isDirty == this.isDirty &&
          other.name == this.name &&
          other.payloadJson == this.payloadJson);
}

class HabitTemplatesCompanion extends UpdateCompanion<HabitTemplateRow> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int?> deletedAt;
  final Value<String> deviceId;
  final Value<bool> isDirty;
  final Value<String> name;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const HabitTemplatesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.name = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HabitTemplatesCompanion.insert({
    required String id,
    required int updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.isDirty = const Value.absent(),
    required String name,
    required String payloadJson,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId),
       name = Value(name),
       payloadJson = Value(payloadJson);
  static Insertable<HabitTemplateRow> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<String>? deviceId,
    Expression<bool>? isDirty,
    Expression<String>? name,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (isDirty != null) 'is_dirty': isDirty,
      if (name != null) 'name': name,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HabitTemplatesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int?>? deletedAt,
    Value<String>? deviceId,
    Value<bool>? isDirty,
    Value<String>? name,
    Value<String>? payloadJson,
    Value<int>? rowid,
  }) {
    return HabitTemplatesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      isDirty: isDirty ?? this.isDirty,
      name: name ?? this.name,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('isDirty: $isDirty, ')
          ..write('name: $name, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeviceStateTableTable extends DeviceStateTable
    with TableInfo<$DeviceStateTableTable, DeviceStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeviceStateTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _windowXMeta = const VerificationMeta(
    'windowX',
  );
  @override
  late final GeneratedColumn<double> windowX = GeneratedColumn<double>(
    'window_x',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _windowYMeta = const VerificationMeta(
    'windowY',
  );
  @override
  late final GeneratedColumn<double> windowY = GeneratedColumn<double>(
    'window_y',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _windowWidthMeta = const VerificationMeta(
    'windowWidth',
  );
  @override
  late final GeneratedColumn<double> windowWidth = GeneratedColumn<double>(
    'window_width',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _windowHeightMeta = const VerificationMeta(
    'windowHeight',
  );
  @override
  late final GeneratedColumn<double> windowHeight = GeneratedColumn<double>(
    'window_height',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notificationPermissionStateMeta =
      const VerificationMeta('notificationPermissionState');
  @override
  late final GeneratedColumn<String> notificationPermissionState =
      GeneratedColumn<String>(
        'notification_permission_state',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('unknown'),
      );
  static const VerificationMeta _lastAutoBackupAtMeta = const VerificationMeta(
    'lastAutoBackupAt',
  );
  @override
  late final GeneratedColumn<int> lastAutoBackupAt = GeneratedColumn<int>(
    'last_auto_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userNameMeta = const VerificationMeta(
    'userName',
  );
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
    'user_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _hasSeenTutorialMeta = const VerificationMeta(
    'hasSeenTutorial',
  );
  @override
  late final GeneratedColumn<bool> hasSeenTutorial = GeneratedColumn<bool>(
    'has_seen_tutorial',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_seen_tutorial" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deviceId,
    windowX,
    windowY,
    windowWidth,
    windowHeight,
    notificationPermissionState,
    lastAutoBackupAt,
    userName,
    hasSeenTutorial,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'device_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<DeviceStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('window_x')) {
      context.handle(
        _windowXMeta,
        windowX.isAcceptableOrUnknown(data['window_x']!, _windowXMeta),
      );
    }
    if (data.containsKey('window_y')) {
      context.handle(
        _windowYMeta,
        windowY.isAcceptableOrUnknown(data['window_y']!, _windowYMeta),
      );
    }
    if (data.containsKey('window_width')) {
      context.handle(
        _windowWidthMeta,
        windowWidth.isAcceptableOrUnknown(
          data['window_width']!,
          _windowWidthMeta,
        ),
      );
    }
    if (data.containsKey('window_height')) {
      context.handle(
        _windowHeightMeta,
        windowHeight.isAcceptableOrUnknown(
          data['window_height']!,
          _windowHeightMeta,
        ),
      );
    }
    if (data.containsKey('notification_permission_state')) {
      context.handle(
        _notificationPermissionStateMeta,
        notificationPermissionState.isAcceptableOrUnknown(
          data['notification_permission_state']!,
          _notificationPermissionStateMeta,
        ),
      );
    }
    if (data.containsKey('last_auto_backup_at')) {
      context.handle(
        _lastAutoBackupAtMeta,
        lastAutoBackupAt.isAcceptableOrUnknown(
          data['last_auto_backup_at']!,
          _lastAutoBackupAtMeta,
        ),
      );
    }
    if (data.containsKey('user_name')) {
      context.handle(
        _userNameMeta,
        userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta),
      );
    }
    if (data.containsKey('has_seen_tutorial')) {
      context.handle(
        _hasSeenTutorialMeta,
        hasSeenTutorial.isAcceptableOrUnknown(
          data['has_seen_tutorial']!,
          _hasSeenTutorialMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeviceStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeviceStateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      windowX: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}window_x'],
      ),
      windowY: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}window_y'],
      ),
      windowWidth: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}window_width'],
      ),
      windowHeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}window_height'],
      ),
      notificationPermissionState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notification_permission_state'],
      )!,
      lastAutoBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_auto_backup_at'],
      ),
      userName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_name'],
      )!,
      hasSeenTutorial: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_seen_tutorial'],
      )!,
    );
  }

  @override
  $DeviceStateTableTable createAlias(String alias) {
    return $DeviceStateTableTable(attachedDatabase, alias);
  }
}

class DeviceStateRow extends DataClass implements Insertable<DeviceStateRow> {
  final String id;
  final String deviceId;
  final double? windowX;
  final double? windowY;
  final double? windowWidth;
  final double? windowHeight;
  final String notificationPermissionState;
  final int? lastAutoBackupAt;
  final String userName;
  final bool hasSeenTutorial;
  const DeviceStateRow({
    required this.id,
    required this.deviceId,
    this.windowX,
    this.windowY,
    this.windowWidth,
    this.windowHeight,
    required this.notificationPermissionState,
    this.lastAutoBackupAt,
    required this.userName,
    required this.hasSeenTutorial,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['device_id'] = Variable<String>(deviceId);
    if (!nullToAbsent || windowX != null) {
      map['window_x'] = Variable<double>(windowX);
    }
    if (!nullToAbsent || windowY != null) {
      map['window_y'] = Variable<double>(windowY);
    }
    if (!nullToAbsent || windowWidth != null) {
      map['window_width'] = Variable<double>(windowWidth);
    }
    if (!nullToAbsent || windowHeight != null) {
      map['window_height'] = Variable<double>(windowHeight);
    }
    map['notification_permission_state'] = Variable<String>(
      notificationPermissionState,
    );
    if (!nullToAbsent || lastAutoBackupAt != null) {
      map['last_auto_backup_at'] = Variable<int>(lastAutoBackupAt);
    }
    map['user_name'] = Variable<String>(userName);
    map['has_seen_tutorial'] = Variable<bool>(hasSeenTutorial);
    return map;
  }

  DeviceStateTableCompanion toCompanion(bool nullToAbsent) {
    return DeviceStateTableCompanion(
      id: Value(id),
      deviceId: Value(deviceId),
      windowX: windowX == null && nullToAbsent
          ? const Value.absent()
          : Value(windowX),
      windowY: windowY == null && nullToAbsent
          ? const Value.absent()
          : Value(windowY),
      windowWidth: windowWidth == null && nullToAbsent
          ? const Value.absent()
          : Value(windowWidth),
      windowHeight: windowHeight == null && nullToAbsent
          ? const Value.absent()
          : Value(windowHeight),
      notificationPermissionState: Value(notificationPermissionState),
      lastAutoBackupAt: lastAutoBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAutoBackupAt),
      userName: Value(userName),
      hasSeenTutorial: Value(hasSeenTutorial),
    );
  }

  factory DeviceStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeviceStateRow(
      id: serializer.fromJson<String>(json['id']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      windowX: serializer.fromJson<double?>(json['windowX']),
      windowY: serializer.fromJson<double?>(json['windowY']),
      windowWidth: serializer.fromJson<double?>(json['windowWidth']),
      windowHeight: serializer.fromJson<double?>(json['windowHeight']),
      notificationPermissionState: serializer.fromJson<String>(
        json['notificationPermissionState'],
      ),
      lastAutoBackupAt: serializer.fromJson<int?>(json['lastAutoBackupAt']),
      userName: serializer.fromJson<String>(json['userName']),
      hasSeenTutorial: serializer.fromJson<bool>(json['hasSeenTutorial']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deviceId': serializer.toJson<String>(deviceId),
      'windowX': serializer.toJson<double?>(windowX),
      'windowY': serializer.toJson<double?>(windowY),
      'windowWidth': serializer.toJson<double?>(windowWidth),
      'windowHeight': serializer.toJson<double?>(windowHeight),
      'notificationPermissionState': serializer.toJson<String>(
        notificationPermissionState,
      ),
      'lastAutoBackupAt': serializer.toJson<int?>(lastAutoBackupAt),
      'userName': serializer.toJson<String>(userName),
      'hasSeenTutorial': serializer.toJson<bool>(hasSeenTutorial),
    };
  }

  DeviceStateRow copyWith({
    String? id,
    String? deviceId,
    Value<double?> windowX = const Value.absent(),
    Value<double?> windowY = const Value.absent(),
    Value<double?> windowWidth = const Value.absent(),
    Value<double?> windowHeight = const Value.absent(),
    String? notificationPermissionState,
    Value<int?> lastAutoBackupAt = const Value.absent(),
    String? userName,
    bool? hasSeenTutorial,
  }) => DeviceStateRow(
    id: id ?? this.id,
    deviceId: deviceId ?? this.deviceId,
    windowX: windowX.present ? windowX.value : this.windowX,
    windowY: windowY.present ? windowY.value : this.windowY,
    windowWidth: windowWidth.present ? windowWidth.value : this.windowWidth,
    windowHeight: windowHeight.present ? windowHeight.value : this.windowHeight,
    notificationPermissionState:
        notificationPermissionState ?? this.notificationPermissionState,
    lastAutoBackupAt: lastAutoBackupAt.present
        ? lastAutoBackupAt.value
        : this.lastAutoBackupAt,
    userName: userName ?? this.userName,
    hasSeenTutorial: hasSeenTutorial ?? this.hasSeenTutorial,
  );
  DeviceStateRow copyWithCompanion(DeviceStateTableCompanion data) {
    return DeviceStateRow(
      id: data.id.present ? data.id.value : this.id,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      windowX: data.windowX.present ? data.windowX.value : this.windowX,
      windowY: data.windowY.present ? data.windowY.value : this.windowY,
      windowWidth: data.windowWidth.present
          ? data.windowWidth.value
          : this.windowWidth,
      windowHeight: data.windowHeight.present
          ? data.windowHeight.value
          : this.windowHeight,
      notificationPermissionState: data.notificationPermissionState.present
          ? data.notificationPermissionState.value
          : this.notificationPermissionState,
      lastAutoBackupAt: data.lastAutoBackupAt.present
          ? data.lastAutoBackupAt.value
          : this.lastAutoBackupAt,
      userName: data.userName.present ? data.userName.value : this.userName,
      hasSeenTutorial: data.hasSeenTutorial.present
          ? data.hasSeenTutorial.value
          : this.hasSeenTutorial,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeviceStateRow(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('windowX: $windowX, ')
          ..write('windowY: $windowY, ')
          ..write('windowWidth: $windowWidth, ')
          ..write('windowHeight: $windowHeight, ')
          ..write('notificationPermissionState: $notificationPermissionState, ')
          ..write('lastAutoBackupAt: $lastAutoBackupAt, ')
          ..write('userName: $userName, ')
          ..write('hasSeenTutorial: $hasSeenTutorial')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deviceId,
    windowX,
    windowY,
    windowWidth,
    windowHeight,
    notificationPermissionState,
    lastAutoBackupAt,
    userName,
    hasSeenTutorial,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeviceStateRow &&
          other.id == this.id &&
          other.deviceId == this.deviceId &&
          other.windowX == this.windowX &&
          other.windowY == this.windowY &&
          other.windowWidth == this.windowWidth &&
          other.windowHeight == this.windowHeight &&
          other.notificationPermissionState ==
              this.notificationPermissionState &&
          other.lastAutoBackupAt == this.lastAutoBackupAt &&
          other.userName == this.userName &&
          other.hasSeenTutorial == this.hasSeenTutorial);
}

class DeviceStateTableCompanion extends UpdateCompanion<DeviceStateRow> {
  final Value<String> id;
  final Value<String> deviceId;
  final Value<double?> windowX;
  final Value<double?> windowY;
  final Value<double?> windowWidth;
  final Value<double?> windowHeight;
  final Value<String> notificationPermissionState;
  final Value<int?> lastAutoBackupAt;
  final Value<String> userName;
  final Value<bool> hasSeenTutorial;
  final Value<int> rowid;
  const DeviceStateTableCompanion({
    this.id = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.windowX = const Value.absent(),
    this.windowY = const Value.absent(),
    this.windowWidth = const Value.absent(),
    this.windowHeight = const Value.absent(),
    this.notificationPermissionState = const Value.absent(),
    this.lastAutoBackupAt = const Value.absent(),
    this.userName = const Value.absent(),
    this.hasSeenTutorial = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeviceStateTableCompanion.insert({
    required String id,
    required String deviceId,
    this.windowX = const Value.absent(),
    this.windowY = const Value.absent(),
    this.windowWidth = const Value.absent(),
    this.windowHeight = const Value.absent(),
    this.notificationPermissionState = const Value.absent(),
    this.lastAutoBackupAt = const Value.absent(),
    this.userName = const Value.absent(),
    this.hasSeenTutorial = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deviceId = Value(deviceId);
  static Insertable<DeviceStateRow> custom({
    Expression<String>? id,
    Expression<String>? deviceId,
    Expression<double>? windowX,
    Expression<double>? windowY,
    Expression<double>? windowWidth,
    Expression<double>? windowHeight,
    Expression<String>? notificationPermissionState,
    Expression<int>? lastAutoBackupAt,
    Expression<String>? userName,
    Expression<bool>? hasSeenTutorial,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceId != null) 'device_id': deviceId,
      if (windowX != null) 'window_x': windowX,
      if (windowY != null) 'window_y': windowY,
      if (windowWidth != null) 'window_width': windowWidth,
      if (windowHeight != null) 'window_height': windowHeight,
      if (notificationPermissionState != null)
        'notification_permission_state': notificationPermissionState,
      if (lastAutoBackupAt != null) 'last_auto_backup_at': lastAutoBackupAt,
      if (userName != null) 'user_name': userName,
      if (hasSeenTutorial != null) 'has_seen_tutorial': hasSeenTutorial,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeviceStateTableCompanion copyWith({
    Value<String>? id,
    Value<String>? deviceId,
    Value<double?>? windowX,
    Value<double?>? windowY,
    Value<double?>? windowWidth,
    Value<double?>? windowHeight,
    Value<String>? notificationPermissionState,
    Value<int?>? lastAutoBackupAt,
    Value<String>? userName,
    Value<bool>? hasSeenTutorial,
    Value<int>? rowid,
  }) {
    return DeviceStateTableCompanion(
      id: id ?? this.id,
      deviceId: deviceId ?? this.deviceId,
      windowX: windowX ?? this.windowX,
      windowY: windowY ?? this.windowY,
      windowWidth: windowWidth ?? this.windowWidth,
      windowHeight: windowHeight ?? this.windowHeight,
      notificationPermissionState:
          notificationPermissionState ?? this.notificationPermissionState,
      lastAutoBackupAt: lastAutoBackupAt ?? this.lastAutoBackupAt,
      userName: userName ?? this.userName,
      hasSeenTutorial: hasSeenTutorial ?? this.hasSeenTutorial,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (windowX.present) {
      map['window_x'] = Variable<double>(windowX.value);
    }
    if (windowY.present) {
      map['window_y'] = Variable<double>(windowY.value);
    }
    if (windowWidth.present) {
      map['window_width'] = Variable<double>(windowWidth.value);
    }
    if (windowHeight.present) {
      map['window_height'] = Variable<double>(windowHeight.value);
    }
    if (notificationPermissionState.present) {
      map['notification_permission_state'] = Variable<String>(
        notificationPermissionState.value,
      );
    }
    if (lastAutoBackupAt.present) {
      map['last_auto_backup_at'] = Variable<int>(lastAutoBackupAt.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (hasSeenTutorial.present) {
      map['has_seen_tutorial'] = Variable<bool>(hasSeenTutorial.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeviceStateTableCompanion(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('windowX: $windowX, ')
          ..write('windowY: $windowY, ')
          ..write('windowWidth: $windowWidth, ')
          ..write('windowHeight: $windowHeight, ')
          ..write('notificationPermissionState: $notificationPermissionState, ')
          ..write('lastAutoBackupAt: $lastAutoBackupAt, ')
          ..write('userName: $userName, ')
          ..write('hasSeenTutorial: $hasSeenTutorial, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncCursorsTable extends SyncCursors
    with TableInfo<$SyncCursorsTable, SyncCursorRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncCursorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _collectionNameMeta = const VerificationMeta(
    'collectionName',
  );
  @override
  late final GeneratedColumn<String> collectionName = GeneratedColumn<String>(
    'collection_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSyncedUpdatedAtMeta =
      const VerificationMeta('lastSyncedUpdatedAt');
  @override
  late final GeneratedColumn<int> lastSyncedUpdatedAt = GeneratedColumn<int>(
    'last_synced_updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [collectionName, lastSyncedUpdatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_cursors';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncCursorRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('collection_name')) {
      context.handle(
        _collectionNameMeta,
        collectionName.isAcceptableOrUnknown(
          data['collection_name']!,
          _collectionNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_collectionNameMeta);
    }
    if (data.containsKey('last_synced_updated_at')) {
      context.handle(
        _lastSyncedUpdatedAtMeta,
        lastSyncedUpdatedAt.isAcceptableOrUnknown(
          data['last_synced_updated_at']!,
          _lastSyncedUpdatedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {collectionName};
  @override
  SyncCursorRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncCursorRow(
      collectionName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection_name'],
      )!,
      lastSyncedUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_synced_updated_at'],
      )!,
    );
  }

  @override
  $SyncCursorsTable createAlias(String alias) {
    return $SyncCursorsTable(attachedDatabase, alias);
  }
}

class SyncCursorRow extends DataClass implements Insertable<SyncCursorRow> {
  final String collectionName;
  final int lastSyncedUpdatedAt;
  const SyncCursorRow({
    required this.collectionName,
    required this.lastSyncedUpdatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['collection_name'] = Variable<String>(collectionName);
    map['last_synced_updated_at'] = Variable<int>(lastSyncedUpdatedAt);
    return map;
  }

  SyncCursorsCompanion toCompanion(bool nullToAbsent) {
    return SyncCursorsCompanion(
      collectionName: Value(collectionName),
      lastSyncedUpdatedAt: Value(lastSyncedUpdatedAt),
    );
  }

  factory SyncCursorRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncCursorRow(
      collectionName: serializer.fromJson<String>(json['collectionName']),
      lastSyncedUpdatedAt: serializer.fromJson<int>(
        json['lastSyncedUpdatedAt'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'collectionName': serializer.toJson<String>(collectionName),
      'lastSyncedUpdatedAt': serializer.toJson<int>(lastSyncedUpdatedAt),
    };
  }

  SyncCursorRow copyWith({String? collectionName, int? lastSyncedUpdatedAt}) =>
      SyncCursorRow(
        collectionName: collectionName ?? this.collectionName,
        lastSyncedUpdatedAt: lastSyncedUpdatedAt ?? this.lastSyncedUpdatedAt,
      );
  SyncCursorRow copyWithCompanion(SyncCursorsCompanion data) {
    return SyncCursorRow(
      collectionName: data.collectionName.present
          ? data.collectionName.value
          : this.collectionName,
      lastSyncedUpdatedAt: data.lastSyncedUpdatedAt.present
          ? data.lastSyncedUpdatedAt.value
          : this.lastSyncedUpdatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorRow(')
          ..write('collectionName: $collectionName, ')
          ..write('lastSyncedUpdatedAt: $lastSyncedUpdatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(collectionName, lastSyncedUpdatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncCursorRow &&
          other.collectionName == this.collectionName &&
          other.lastSyncedUpdatedAt == this.lastSyncedUpdatedAt);
}

class SyncCursorsCompanion extends UpdateCompanion<SyncCursorRow> {
  final Value<String> collectionName;
  final Value<int> lastSyncedUpdatedAt;
  final Value<int> rowid;
  const SyncCursorsCompanion({
    this.collectionName = const Value.absent(),
    this.lastSyncedUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncCursorsCompanion.insert({
    required String collectionName,
    this.lastSyncedUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : collectionName = Value(collectionName);
  static Insertable<SyncCursorRow> custom({
    Expression<String>? collectionName,
    Expression<int>? lastSyncedUpdatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (collectionName != null) 'collection_name': collectionName,
      if (lastSyncedUpdatedAt != null)
        'last_synced_updated_at': lastSyncedUpdatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncCursorsCompanion copyWith({
    Value<String>? collectionName,
    Value<int>? lastSyncedUpdatedAt,
    Value<int>? rowid,
  }) {
    return SyncCursorsCompanion(
      collectionName: collectionName ?? this.collectionName,
      lastSyncedUpdatedAt: lastSyncedUpdatedAt ?? this.lastSyncedUpdatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (collectionName.present) {
      map['collection_name'] = Variable<String>(collectionName.value);
    }
    if (lastSyncedUpdatedAt.present) {
      map['last_synced_updated_at'] = Variable<int>(lastSyncedUpdatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorsCompanion(')
          ..write('collectionName: $collectionName, ')
          ..write('lastSyncedUpdatedAt: $lastSyncedUpdatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TimerStatesTable extends TimerStates
    with TableInfo<$TimerStatesTable, TimerStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimerStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _habitIdMeta = const VerificationMeta(
    'habitId',
  );
  @override
  late final GeneratedColumn<String> habitId = GeneratedColumn<String>(
    'habit_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES habits (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _startedAtUtcMeta = const VerificationMeta(
    'startedAtUtc',
  );
  @override
  late final GeneratedColumn<int> startedAtUtc = GeneratedColumn<int>(
    'started_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accumulatedSecondsMeta =
      const VerificationMeta('accumulatedSeconds');
  @override
  late final GeneratedColumn<int> accumulatedSeconds = GeneratedColumn<int>(
    'accumulated_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isRunningMeta = const VerificationMeta(
    'isRunning',
  );
  @override
  late final GeneratedColumn<bool> isRunning = GeneratedColumn<bool>(
    'is_running',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_running" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PomodoroPhase?, String>
  pomodoroPhase = GeneratedColumn<String>(
    'pomodoro_phase',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<PomodoroPhase?>($TimerStatesTable.$converterpomodoroPhasen);
  static const VerificationMeta _pomodoroCompletedCyclesMeta =
      const VerificationMeta('pomodoroCompletedCycles');
  @override
  late final GeneratedColumn<int> pomodoroCompletedCycles =
      GeneratedColumn<int>(
        'pomodoro_completed_cycles',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  @override
  List<GeneratedColumn> get $columns => [
    habitId,
    startedAtUtc,
    accumulatedSeconds,
    isRunning,
    pomodoroPhase,
    pomodoroCompletedCycles,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'timer_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimerStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('habit_id')) {
      context.handle(
        _habitIdMeta,
        habitId.isAcceptableOrUnknown(data['habit_id']!, _habitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_habitIdMeta);
    }
    if (data.containsKey('started_at_utc')) {
      context.handle(
        _startedAtUtcMeta,
        startedAtUtc.isAcceptableOrUnknown(
          data['started_at_utc']!,
          _startedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('accumulated_seconds')) {
      context.handle(
        _accumulatedSecondsMeta,
        accumulatedSeconds.isAcceptableOrUnknown(
          data['accumulated_seconds']!,
          _accumulatedSecondsMeta,
        ),
      );
    }
    if (data.containsKey('is_running')) {
      context.handle(
        _isRunningMeta,
        isRunning.isAcceptableOrUnknown(data['is_running']!, _isRunningMeta),
      );
    }
    if (data.containsKey('pomodoro_completed_cycles')) {
      context.handle(
        _pomodoroCompletedCyclesMeta,
        pomodoroCompletedCycles.isAcceptableOrUnknown(
          data['pomodoro_completed_cycles']!,
          _pomodoroCompletedCyclesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {habitId};
  @override
  TimerStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimerStateRow(
      habitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}habit_id'],
      )!,
      startedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at_utc'],
      ),
      accumulatedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accumulated_seconds'],
      )!,
      isRunning: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_running'],
      )!,
      pomodoroPhase: $TimerStatesTable.$converterpomodoroPhasen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}pomodoro_phase'],
        ),
      ),
      pomodoroCompletedCycles: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pomodoro_completed_cycles'],
      )!,
    );
  }

  @override
  $TimerStatesTable createAlias(String alias) {
    return $TimerStatesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PomodoroPhase, String, String>
  $converterpomodoroPhase = const EnumNameConverter<PomodoroPhase>(
    PomodoroPhase.values,
  );
  static JsonTypeConverter2<PomodoroPhase?, String?, String?>
  $converterpomodoroPhasen = JsonTypeConverter2.asNullable(
    $converterpomodoroPhase,
  );
}

class TimerStateRow extends DataClass implements Insertable<TimerStateRow> {
  final String habitId;
  final int? startedAtUtc;
  final int accumulatedSeconds;
  final bool isRunning;
  final PomodoroPhase? pomodoroPhase;
  final int pomodoroCompletedCycles;
  const TimerStateRow({
    required this.habitId,
    this.startedAtUtc,
    required this.accumulatedSeconds,
    required this.isRunning,
    this.pomodoroPhase,
    required this.pomodoroCompletedCycles,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['habit_id'] = Variable<String>(habitId);
    if (!nullToAbsent || startedAtUtc != null) {
      map['started_at_utc'] = Variable<int>(startedAtUtc);
    }
    map['accumulated_seconds'] = Variable<int>(accumulatedSeconds);
    map['is_running'] = Variable<bool>(isRunning);
    if (!nullToAbsent || pomodoroPhase != null) {
      map['pomodoro_phase'] = Variable<String>(
        $TimerStatesTable.$converterpomodoroPhasen.toSql(pomodoroPhase),
      );
    }
    map['pomodoro_completed_cycles'] = Variable<int>(pomodoroCompletedCycles);
    return map;
  }

  TimerStatesCompanion toCompanion(bool nullToAbsent) {
    return TimerStatesCompanion(
      habitId: Value(habitId),
      startedAtUtc: startedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAtUtc),
      accumulatedSeconds: Value(accumulatedSeconds),
      isRunning: Value(isRunning),
      pomodoroPhase: pomodoroPhase == null && nullToAbsent
          ? const Value.absent()
          : Value(pomodoroPhase),
      pomodoroCompletedCycles: Value(pomodoroCompletedCycles),
    );
  }

  factory TimerStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimerStateRow(
      habitId: serializer.fromJson<String>(json['habitId']),
      startedAtUtc: serializer.fromJson<int?>(json['startedAtUtc']),
      accumulatedSeconds: serializer.fromJson<int>(json['accumulatedSeconds']),
      isRunning: serializer.fromJson<bool>(json['isRunning']),
      pomodoroPhase: $TimerStatesTable.$converterpomodoroPhasen.fromJson(
        serializer.fromJson<String?>(json['pomodoroPhase']),
      ),
      pomodoroCompletedCycles: serializer.fromJson<int>(
        json['pomodoroCompletedCycles'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'habitId': serializer.toJson<String>(habitId),
      'startedAtUtc': serializer.toJson<int?>(startedAtUtc),
      'accumulatedSeconds': serializer.toJson<int>(accumulatedSeconds),
      'isRunning': serializer.toJson<bool>(isRunning),
      'pomodoroPhase': serializer.toJson<String?>(
        $TimerStatesTable.$converterpomodoroPhasen.toJson(pomodoroPhase),
      ),
      'pomodoroCompletedCycles': serializer.toJson<int>(
        pomodoroCompletedCycles,
      ),
    };
  }

  TimerStateRow copyWith({
    String? habitId,
    Value<int?> startedAtUtc = const Value.absent(),
    int? accumulatedSeconds,
    bool? isRunning,
    Value<PomodoroPhase?> pomodoroPhase = const Value.absent(),
    int? pomodoroCompletedCycles,
  }) => TimerStateRow(
    habitId: habitId ?? this.habitId,
    startedAtUtc: startedAtUtc.present ? startedAtUtc.value : this.startedAtUtc,
    accumulatedSeconds: accumulatedSeconds ?? this.accumulatedSeconds,
    isRunning: isRunning ?? this.isRunning,
    pomodoroPhase: pomodoroPhase.present
        ? pomodoroPhase.value
        : this.pomodoroPhase,
    pomodoroCompletedCycles:
        pomodoroCompletedCycles ?? this.pomodoroCompletedCycles,
  );
  TimerStateRow copyWithCompanion(TimerStatesCompanion data) {
    return TimerStateRow(
      habitId: data.habitId.present ? data.habitId.value : this.habitId,
      startedAtUtc: data.startedAtUtc.present
          ? data.startedAtUtc.value
          : this.startedAtUtc,
      accumulatedSeconds: data.accumulatedSeconds.present
          ? data.accumulatedSeconds.value
          : this.accumulatedSeconds,
      isRunning: data.isRunning.present ? data.isRunning.value : this.isRunning,
      pomodoroPhase: data.pomodoroPhase.present
          ? data.pomodoroPhase.value
          : this.pomodoroPhase,
      pomodoroCompletedCycles: data.pomodoroCompletedCycles.present
          ? data.pomodoroCompletedCycles.value
          : this.pomodoroCompletedCycles,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimerStateRow(')
          ..write('habitId: $habitId, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('accumulatedSeconds: $accumulatedSeconds, ')
          ..write('isRunning: $isRunning, ')
          ..write('pomodoroPhase: $pomodoroPhase, ')
          ..write('pomodoroCompletedCycles: $pomodoroCompletedCycles')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    habitId,
    startedAtUtc,
    accumulatedSeconds,
    isRunning,
    pomodoroPhase,
    pomodoroCompletedCycles,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimerStateRow &&
          other.habitId == this.habitId &&
          other.startedAtUtc == this.startedAtUtc &&
          other.accumulatedSeconds == this.accumulatedSeconds &&
          other.isRunning == this.isRunning &&
          other.pomodoroPhase == this.pomodoroPhase &&
          other.pomodoroCompletedCycles == this.pomodoroCompletedCycles);
}

class TimerStatesCompanion extends UpdateCompanion<TimerStateRow> {
  final Value<String> habitId;
  final Value<int?> startedAtUtc;
  final Value<int> accumulatedSeconds;
  final Value<bool> isRunning;
  final Value<PomodoroPhase?> pomodoroPhase;
  final Value<int> pomodoroCompletedCycles;
  final Value<int> rowid;
  const TimerStatesCompanion({
    this.habitId = const Value.absent(),
    this.startedAtUtc = const Value.absent(),
    this.accumulatedSeconds = const Value.absent(),
    this.isRunning = const Value.absent(),
    this.pomodoroPhase = const Value.absent(),
    this.pomodoroCompletedCycles = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TimerStatesCompanion.insert({
    required String habitId,
    this.startedAtUtc = const Value.absent(),
    this.accumulatedSeconds = const Value.absent(),
    this.isRunning = const Value.absent(),
    this.pomodoroPhase = const Value.absent(),
    this.pomodoroCompletedCycles = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : habitId = Value(habitId);
  static Insertable<TimerStateRow> custom({
    Expression<String>? habitId,
    Expression<int>? startedAtUtc,
    Expression<int>? accumulatedSeconds,
    Expression<bool>? isRunning,
    Expression<String>? pomodoroPhase,
    Expression<int>? pomodoroCompletedCycles,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (habitId != null) 'habit_id': habitId,
      if (startedAtUtc != null) 'started_at_utc': startedAtUtc,
      if (accumulatedSeconds != null) 'accumulated_seconds': accumulatedSeconds,
      if (isRunning != null) 'is_running': isRunning,
      if (pomodoroPhase != null) 'pomodoro_phase': pomodoroPhase,
      if (pomodoroCompletedCycles != null)
        'pomodoro_completed_cycles': pomodoroCompletedCycles,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TimerStatesCompanion copyWith({
    Value<String>? habitId,
    Value<int?>? startedAtUtc,
    Value<int>? accumulatedSeconds,
    Value<bool>? isRunning,
    Value<PomodoroPhase?>? pomodoroPhase,
    Value<int>? pomodoroCompletedCycles,
    Value<int>? rowid,
  }) {
    return TimerStatesCompanion(
      habitId: habitId ?? this.habitId,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
      accumulatedSeconds: accumulatedSeconds ?? this.accumulatedSeconds,
      isRunning: isRunning ?? this.isRunning,
      pomodoroPhase: pomodoroPhase ?? this.pomodoroPhase,
      pomodoroCompletedCycles:
          pomodoroCompletedCycles ?? this.pomodoroCompletedCycles,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (habitId.present) {
      map['habit_id'] = Variable<String>(habitId.value);
    }
    if (startedAtUtc.present) {
      map['started_at_utc'] = Variable<int>(startedAtUtc.value);
    }
    if (accumulatedSeconds.present) {
      map['accumulated_seconds'] = Variable<int>(accumulatedSeconds.value);
    }
    if (isRunning.present) {
      map['is_running'] = Variable<bool>(isRunning.value);
    }
    if (pomodoroPhase.present) {
      map['pomodoro_phase'] = Variable<String>(
        $TimerStatesTable.$converterpomodoroPhasen.toSql(pomodoroPhase.value),
      );
    }
    if (pomodoroCompletedCycles.present) {
      map['pomodoro_completed_cycles'] = Variable<int>(
        pomodoroCompletedCycles.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimerStatesCompanion(')
          ..write('habitId: $habitId, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('accumulatedSeconds: $accumulatedSeconds, ')
          ..write('isRunning: $isRunning, ')
          ..write('pomodoroPhase: $pomodoroPhase, ')
          ..write('pomodoroCompletedCycles: $pomodoroCompletedCycles, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderHealthLogsTable extends ReminderHealthLogs
    with TableInfo<$ReminderHealthLogsTable, ReminderHealthLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderHealthLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledAtUtcMeta = const VerificationMeta(
    'scheduledAtUtc',
  );
  @override
  late final GeneratedColumn<int> scheduledAtUtc = GeneratedColumn<int>(
    'scheduled_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checkedAtUtcMeta = const VerificationMeta(
    'checkedAtUtc',
  );
  @override
  late final GeneratedColumn<int> checkedAtUtc = GeneratedColumn<int>(
    'checked_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notificationIdMeta = const VerificationMeta(
    'notificationId',
  );
  @override
  late final GeneratedColumn<int> notificationId = GeneratedColumn<int>(
    'notification_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveredByOsMeta = const VerificationMeta(
    'deliveredByOs',
  );
  @override
  late final GeneratedColumn<bool> deliveredByOs = GeneratedColumn<bool>(
    'delivered_by_os',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("delivered_by_os" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _userConfirmedMeta = const VerificationMeta(
    'userConfirmed',
  );
  @override
  late final GeneratedColumn<bool> userConfirmed = GeneratedColumn<bool>(
    'user_confirmed',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("user_confirmed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scheduledAtUtc,
    checkedAtUtc,
    notificationId,
    deliveredByOs,
    userConfirmed,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_health_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderHealthLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('scheduled_at_utc')) {
      context.handle(
        _scheduledAtUtcMeta,
        scheduledAtUtc.isAcceptableOrUnknown(
          data['scheduled_at_utc']!,
          _scheduledAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledAtUtcMeta);
    }
    if (data.containsKey('checked_at_utc')) {
      context.handle(
        _checkedAtUtcMeta,
        checkedAtUtc.isAcceptableOrUnknown(
          data['checked_at_utc']!,
          _checkedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_checkedAtUtcMeta);
    }
    if (data.containsKey('notification_id')) {
      context.handle(
        _notificationIdMeta,
        notificationId.isAcceptableOrUnknown(
          data['notification_id']!,
          _notificationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notificationIdMeta);
    }
    if (data.containsKey('delivered_by_os')) {
      context.handle(
        _deliveredByOsMeta,
        deliveredByOs.isAcceptableOrUnknown(
          data['delivered_by_os']!,
          _deliveredByOsMeta,
        ),
      );
    }
    if (data.containsKey('user_confirmed')) {
      context.handle(
        _userConfirmedMeta,
        userConfirmed.isAcceptableOrUnknown(
          data['user_confirmed']!,
          _userConfirmedMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderHealthLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderHealthLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      scheduledAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scheduled_at_utc'],
      )!,
      checkedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}checked_at_utc'],
      )!,
      notificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notification_id'],
      )!,
      deliveredByOs: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}delivered_by_os'],
      )!,
      userConfirmed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}user_confirmed'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $ReminderHealthLogsTable createAlias(String alias) {
    return $ReminderHealthLogsTable(attachedDatabase, alias);
  }
}

class ReminderHealthLogRow extends DataClass
    implements Insertable<ReminderHealthLogRow> {
  final String id;
  final int scheduledAtUtc;
  final int checkedAtUtc;
  final int notificationId;
  final bool deliveredByOs;
  final bool? userConfirmed;
  final String? note;
  const ReminderHealthLogRow({
    required this.id,
    required this.scheduledAtUtc,
    required this.checkedAtUtc,
    required this.notificationId,
    required this.deliveredByOs,
    this.userConfirmed,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['scheduled_at_utc'] = Variable<int>(scheduledAtUtc);
    map['checked_at_utc'] = Variable<int>(checkedAtUtc);
    map['notification_id'] = Variable<int>(notificationId);
    map['delivered_by_os'] = Variable<bool>(deliveredByOs);
    if (!nullToAbsent || userConfirmed != null) {
      map['user_confirmed'] = Variable<bool>(userConfirmed);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  ReminderHealthLogsCompanion toCompanion(bool nullToAbsent) {
    return ReminderHealthLogsCompanion(
      id: Value(id),
      scheduledAtUtc: Value(scheduledAtUtc),
      checkedAtUtc: Value(checkedAtUtc),
      notificationId: Value(notificationId),
      deliveredByOs: Value(deliveredByOs),
      userConfirmed: userConfirmed == null && nullToAbsent
          ? const Value.absent()
          : Value(userConfirmed),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory ReminderHealthLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderHealthLogRow(
      id: serializer.fromJson<String>(json['id']),
      scheduledAtUtc: serializer.fromJson<int>(json['scheduledAtUtc']),
      checkedAtUtc: serializer.fromJson<int>(json['checkedAtUtc']),
      notificationId: serializer.fromJson<int>(json['notificationId']),
      deliveredByOs: serializer.fromJson<bool>(json['deliveredByOs']),
      userConfirmed: serializer.fromJson<bool?>(json['userConfirmed']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scheduledAtUtc': serializer.toJson<int>(scheduledAtUtc),
      'checkedAtUtc': serializer.toJson<int>(checkedAtUtc),
      'notificationId': serializer.toJson<int>(notificationId),
      'deliveredByOs': serializer.toJson<bool>(deliveredByOs),
      'userConfirmed': serializer.toJson<bool?>(userConfirmed),
      'note': serializer.toJson<String?>(note),
    };
  }

  ReminderHealthLogRow copyWith({
    String? id,
    int? scheduledAtUtc,
    int? checkedAtUtc,
    int? notificationId,
    bool? deliveredByOs,
    Value<bool?> userConfirmed = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => ReminderHealthLogRow(
    id: id ?? this.id,
    scheduledAtUtc: scheduledAtUtc ?? this.scheduledAtUtc,
    checkedAtUtc: checkedAtUtc ?? this.checkedAtUtc,
    notificationId: notificationId ?? this.notificationId,
    deliveredByOs: deliveredByOs ?? this.deliveredByOs,
    userConfirmed: userConfirmed.present
        ? userConfirmed.value
        : this.userConfirmed,
    note: note.present ? note.value : this.note,
  );
  ReminderHealthLogRow copyWithCompanion(ReminderHealthLogsCompanion data) {
    return ReminderHealthLogRow(
      id: data.id.present ? data.id.value : this.id,
      scheduledAtUtc: data.scheduledAtUtc.present
          ? data.scheduledAtUtc.value
          : this.scheduledAtUtc,
      checkedAtUtc: data.checkedAtUtc.present
          ? data.checkedAtUtc.value
          : this.checkedAtUtc,
      notificationId: data.notificationId.present
          ? data.notificationId.value
          : this.notificationId,
      deliveredByOs: data.deliveredByOs.present
          ? data.deliveredByOs.value
          : this.deliveredByOs,
      userConfirmed: data.userConfirmed.present
          ? data.userConfirmed.value
          : this.userConfirmed,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderHealthLogRow(')
          ..write('id: $id, ')
          ..write('scheduledAtUtc: $scheduledAtUtc, ')
          ..write('checkedAtUtc: $checkedAtUtc, ')
          ..write('notificationId: $notificationId, ')
          ..write('deliveredByOs: $deliveredByOs, ')
          ..write('userConfirmed: $userConfirmed, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    scheduledAtUtc,
    checkedAtUtc,
    notificationId,
    deliveredByOs,
    userConfirmed,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderHealthLogRow &&
          other.id == this.id &&
          other.scheduledAtUtc == this.scheduledAtUtc &&
          other.checkedAtUtc == this.checkedAtUtc &&
          other.notificationId == this.notificationId &&
          other.deliveredByOs == this.deliveredByOs &&
          other.userConfirmed == this.userConfirmed &&
          other.note == this.note);
}

class ReminderHealthLogsCompanion
    extends UpdateCompanion<ReminderHealthLogRow> {
  final Value<String> id;
  final Value<int> scheduledAtUtc;
  final Value<int> checkedAtUtc;
  final Value<int> notificationId;
  final Value<bool> deliveredByOs;
  final Value<bool?> userConfirmed;
  final Value<String?> note;
  final Value<int> rowid;
  const ReminderHealthLogsCompanion({
    this.id = const Value.absent(),
    this.scheduledAtUtc = const Value.absent(),
    this.checkedAtUtc = const Value.absent(),
    this.notificationId = const Value.absent(),
    this.deliveredByOs = const Value.absent(),
    this.userConfirmed = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderHealthLogsCompanion.insert({
    required String id,
    required int scheduledAtUtc,
    required int checkedAtUtc,
    required int notificationId,
    this.deliveredByOs = const Value.absent(),
    this.userConfirmed = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       scheduledAtUtc = Value(scheduledAtUtc),
       checkedAtUtc = Value(checkedAtUtc),
       notificationId = Value(notificationId);
  static Insertable<ReminderHealthLogRow> custom({
    Expression<String>? id,
    Expression<int>? scheduledAtUtc,
    Expression<int>? checkedAtUtc,
    Expression<int>? notificationId,
    Expression<bool>? deliveredByOs,
    Expression<bool>? userConfirmed,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scheduledAtUtc != null) 'scheduled_at_utc': scheduledAtUtc,
      if (checkedAtUtc != null) 'checked_at_utc': checkedAtUtc,
      if (notificationId != null) 'notification_id': notificationId,
      if (deliveredByOs != null) 'delivered_by_os': deliveredByOs,
      if (userConfirmed != null) 'user_confirmed': userConfirmed,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderHealthLogsCompanion copyWith({
    Value<String>? id,
    Value<int>? scheduledAtUtc,
    Value<int>? checkedAtUtc,
    Value<int>? notificationId,
    Value<bool>? deliveredByOs,
    Value<bool?>? userConfirmed,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return ReminderHealthLogsCompanion(
      id: id ?? this.id,
      scheduledAtUtc: scheduledAtUtc ?? this.scheduledAtUtc,
      checkedAtUtc: checkedAtUtc ?? this.checkedAtUtc,
      notificationId: notificationId ?? this.notificationId,
      deliveredByOs: deliveredByOs ?? this.deliveredByOs,
      userConfirmed: userConfirmed ?? this.userConfirmed,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scheduledAtUtc.present) {
      map['scheduled_at_utc'] = Variable<int>(scheduledAtUtc.value);
    }
    if (checkedAtUtc.present) {
      map['checked_at_utc'] = Variable<int>(checkedAtUtc.value);
    }
    if (notificationId.present) {
      map['notification_id'] = Variable<int>(notificationId.value);
    }
    if (deliveredByOs.present) {
      map['delivered_by_os'] = Variable<bool>(deliveredByOs.value);
    }
    if (userConfirmed.present) {
      map['user_confirmed'] = Variable<bool>(userConfirmed.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderHealthLogsCompanion(')
          ..write('id: $id, ')
          ..write('scheduledAtUtc: $scheduledAtUtc, ')
          ..write('checkedAtUtc: $checkedAtUtc, ')
          ..write('notificationId: $notificationId, ')
          ..write('deliveredByOs: $deliveredByOs, ')
          ..write('userConfirmed: $userConfirmed, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudyDoubtsTable extends StudyDoubts
    with TableInfo<$StudyDoubtsTable, StudyDoubtRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudyDoubtsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderMinutesMeta = const VerificationMeta(
    'reminderMinutes',
  );
  @override
  late final GeneratedColumn<int> reminderMinutes = GeneratedColumn<int>(
    'reminder_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1200),
  );
  static const VerificationMeta _isSolvedMeta = const VerificationMeta(
    'isSolved',
  );
  @override
  late final GeneratedColumn<bool> isSolved = GeneratedColumn<bool>(
    'is_solved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_solved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    details,
    imagePath,
    reminderMinutes,
    isSolved,
    createdAtUtc,
    updatedAtUtc,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'study_doubts';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudyDoubtRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('reminder_minutes')) {
      context.handle(
        _reminderMinutesMeta,
        reminderMinutes.isAcceptableOrUnknown(
          data['reminder_minutes']!,
          _reminderMinutesMeta,
        ),
      );
    }
    if (data.containsKey('is_solved')) {
      context.handle(
        _isSolvedMeta,
        isSolved.isAcceptableOrUnknown(data['is_solved']!, _isSolvedMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudyDoubtRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudyDoubtRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      ),
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      reminderMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minutes'],
      )!,
      isSolved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_solved'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $StudyDoubtsTable createAlias(String alias) {
    return $StudyDoubtsTable(attachedDatabase, alias);
  }
}

class StudyDoubtRow extends DataClass implements Insertable<StudyDoubtRow> {
  final String id;
  final String title;
  final String? details;
  final String? imagePath;
  final int reminderMinutes;
  final bool isSolved;
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? deletedAt;
  const StudyDoubtRow({
    required this.id,
    required this.title,
    this.details,
    this.imagePath,
    required this.reminderMinutes,
    required this.isSolved,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || details != null) {
      map['details'] = Variable<String>(details);
    }
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    map['reminder_minutes'] = Variable<int>(reminderMinutes);
    map['is_solved'] = Variable<bool>(isSolved);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  StudyDoubtsCompanion toCompanion(bool nullToAbsent) {
    return StudyDoubtsCompanion(
      id: Value(id),
      title: Value(title),
      details: details == null && nullToAbsent
          ? const Value.absent()
          : Value(details),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      reminderMinutes: Value(reminderMinutes),
      isSolved: Value(isSolved),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory StudyDoubtRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudyDoubtRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      details: serializer.fromJson<String?>(json['details']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      reminderMinutes: serializer.fromJson<int>(json['reminderMinutes']),
      isSolved: serializer.fromJson<bool>(json['isSolved']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'details': serializer.toJson<String?>(details),
      'imagePath': serializer.toJson<String?>(imagePath),
      'reminderMinutes': serializer.toJson<int>(reminderMinutes),
      'isSolved': serializer.toJson<bool>(isSolved),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deletedAt': serializer.toJson<int?>(deletedAt),
    };
  }

  StudyDoubtRow copyWith({
    String? id,
    String? title,
    Value<String?> details = const Value.absent(),
    Value<String?> imagePath = const Value.absent(),
    int? reminderMinutes,
    bool? isSolved,
    int? createdAtUtc,
    int? updatedAtUtc,
    Value<int?> deletedAt = const Value.absent(),
  }) => StudyDoubtRow(
    id: id ?? this.id,
    title: title ?? this.title,
    details: details.present ? details.value : this.details,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    reminderMinutes: reminderMinutes ?? this.reminderMinutes,
    isSolved: isSolved ?? this.isSolved,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  StudyDoubtRow copyWithCompanion(StudyDoubtsCompanion data) {
    return StudyDoubtRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      details: data.details.present ? data.details.value : this.details,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      reminderMinutes: data.reminderMinutes.present
          ? data.reminderMinutes.value
          : this.reminderMinutes,
      isSolved: data.isSolved.present ? data.isSolved.value : this.isSolved,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudyDoubtRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('details: $details, ')
          ..write('imagePath: $imagePath, ')
          ..write('reminderMinutes: $reminderMinutes, ')
          ..write('isSolved: $isSolved, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    details,
    imagePath,
    reminderMinutes,
    isSolved,
    createdAtUtc,
    updatedAtUtc,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudyDoubtRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.details == this.details &&
          other.imagePath == this.imagePath &&
          other.reminderMinutes == this.reminderMinutes &&
          other.isSolved == this.isSolved &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deletedAt == this.deletedAt);
}

class StudyDoubtsCompanion extends UpdateCompanion<StudyDoubtRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String?> details;
  final Value<String?> imagePath;
  final Value<int> reminderMinutes;
  final Value<bool> isSolved;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const StudyDoubtsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.details = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.reminderMinutes = const Value.absent(),
    this.isSolved = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudyDoubtsCompanion.insert({
    required String id,
    required String title,
    this.details = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.reminderMinutes = const Value.absent(),
    this.isSolved = const Value.absent(),
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<StudyDoubtRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? details,
    Expression<String>? imagePath,
    Expression<int>? reminderMinutes,
    Expression<bool>? isSolved,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (details != null) 'details': details,
      if (imagePath != null) 'image_path': imagePath,
      if (reminderMinutes != null) 'reminder_minutes': reminderMinutes,
      if (isSolved != null) 'is_solved': isSolved,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudyDoubtsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String?>? details,
    Value<String?>? imagePath,
    Value<int>? reminderMinutes,
    Value<bool>? isSolved,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return StudyDoubtsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      details: details ?? this.details,
      imagePath: imagePath ?? this.imagePath,
      reminderMinutes: reminderMinutes ?? this.reminderMinutes,
      isSolved: isSolved ?? this.isSolved,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (reminderMinutes.present) {
      map['reminder_minutes'] = Variable<int>(reminderMinutes.value);
    }
    if (isSolved.present) {
      map['is_solved'] = Variable<bool>(isSolved.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudyDoubtsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('details: $details, ')
          ..write('imagePath: $imagePath, ')
          ..write('reminderMinutes: $reminderMinutes, ')
          ..write('isSolved: $isSolved, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PriorityMockAlertsTable extends PriorityMockAlerts
    with TableInfo<$PriorityMockAlertsTable, PriorityMockAlertRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PriorityMockAlertsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderMinutesMeta = const VerificationMeta(
    'reminderMinutes',
  );
  @override
  late final GeneratedColumn<int> reminderMinutes = GeneratedColumn<int>(
    'reminder_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(540),
  );
  static const VerificationMeta _daysMaskMeta = const VerificationMeta(
    'daysMask',
  );
  @override
  late final GeneratedColumn<int> daysMask = GeneratedColumn<int>(
    'days_mask',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isAlarmModeMeta = const VerificationMeta(
    'isAlarmMode',
  );
  @override
  late final GeneratedColumn<bool> isAlarmMode = GeneratedColumn<bool>(
    'is_alarm_mode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_alarm_mode" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    reminderMinutes,
    daysMask,
    isAlarmMode,
    isCompleted,
    updatedAtUtc,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'priority_mock_alerts';
  @override
  VerificationContext validateIntegrity(
    Insertable<PriorityMockAlertRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('reminder_minutes')) {
      context.handle(
        _reminderMinutesMeta,
        reminderMinutes.isAcceptableOrUnknown(
          data['reminder_minutes']!,
          _reminderMinutesMeta,
        ),
      );
    }
    if (data.containsKey('days_mask')) {
      context.handle(
        _daysMaskMeta,
        daysMask.isAcceptableOrUnknown(data['days_mask']!, _daysMaskMeta),
      );
    }
    if (data.containsKey('is_alarm_mode')) {
      context.handle(
        _isAlarmModeMeta,
        isAlarmMode.isAcceptableOrUnknown(
          data['is_alarm_mode']!,
          _isAlarmModeMeta,
        ),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PriorityMockAlertRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PriorityMockAlertRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      reminderMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minutes'],
      )!,
      daysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_mask'],
      ),
      isAlarmMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_alarm_mode'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PriorityMockAlertsTable createAlias(String alias) {
    return $PriorityMockAlertsTable(attachedDatabase, alias);
  }
}

class PriorityMockAlertRow extends DataClass
    implements Insertable<PriorityMockAlertRow> {
  final String id;
  final String title;
  final int reminderMinutes;
  final int? daysMask;
  final bool isAlarmMode;
  final bool isCompleted;
  final int updatedAtUtc;
  final int? deletedAt;
  const PriorityMockAlertRow({
    required this.id,
    required this.title,
    required this.reminderMinutes,
    this.daysMask,
    required this.isAlarmMode,
    required this.isCompleted,
    required this.updatedAtUtc,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['reminder_minutes'] = Variable<int>(reminderMinutes);
    if (!nullToAbsent || daysMask != null) {
      map['days_mask'] = Variable<int>(daysMask);
    }
    map['is_alarm_mode'] = Variable<bool>(isAlarmMode);
    map['is_completed'] = Variable<bool>(isCompleted);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  PriorityMockAlertsCompanion toCompanion(bool nullToAbsent) {
    return PriorityMockAlertsCompanion(
      id: Value(id),
      title: Value(title),
      reminderMinutes: Value(reminderMinutes),
      daysMask: daysMask == null && nullToAbsent
          ? const Value.absent()
          : Value(daysMask),
      isAlarmMode: Value(isAlarmMode),
      isCompleted: Value(isCompleted),
      updatedAtUtc: Value(updatedAtUtc),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PriorityMockAlertRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PriorityMockAlertRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      reminderMinutes: serializer.fromJson<int>(json['reminderMinutes']),
      daysMask: serializer.fromJson<int?>(json['daysMask']),
      isAlarmMode: serializer.fromJson<bool>(json['isAlarmMode']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'reminderMinutes': serializer.toJson<int>(reminderMinutes),
      'daysMask': serializer.toJson<int?>(daysMask),
      'isAlarmMode': serializer.toJson<bool>(isAlarmMode),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deletedAt': serializer.toJson<int?>(deletedAt),
    };
  }

  PriorityMockAlertRow copyWith({
    String? id,
    String? title,
    int? reminderMinutes,
    Value<int?> daysMask = const Value.absent(),
    bool? isAlarmMode,
    bool? isCompleted,
    int? updatedAtUtc,
    Value<int?> deletedAt = const Value.absent(),
  }) => PriorityMockAlertRow(
    id: id ?? this.id,
    title: title ?? this.title,
    reminderMinutes: reminderMinutes ?? this.reminderMinutes,
    daysMask: daysMask.present ? daysMask.value : this.daysMask,
    isAlarmMode: isAlarmMode ?? this.isAlarmMode,
    isCompleted: isCompleted ?? this.isCompleted,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PriorityMockAlertRow copyWithCompanion(PriorityMockAlertsCompanion data) {
    return PriorityMockAlertRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      reminderMinutes: data.reminderMinutes.present
          ? data.reminderMinutes.value
          : this.reminderMinutes,
      daysMask: data.daysMask.present ? data.daysMask.value : this.daysMask,
      isAlarmMode: data.isAlarmMode.present
          ? data.isAlarmMode.value
          : this.isAlarmMode,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PriorityMockAlertRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('reminderMinutes: $reminderMinutes, ')
          ..write('daysMask: $daysMask, ')
          ..write('isAlarmMode: $isAlarmMode, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    reminderMinutes,
    daysMask,
    isAlarmMode,
    isCompleted,
    updatedAtUtc,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PriorityMockAlertRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.reminderMinutes == this.reminderMinutes &&
          other.daysMask == this.daysMask &&
          other.isAlarmMode == this.isAlarmMode &&
          other.isCompleted == this.isCompleted &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deletedAt == this.deletedAt);
}

class PriorityMockAlertsCompanion
    extends UpdateCompanion<PriorityMockAlertRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<int> reminderMinutes;
  final Value<int?> daysMask;
  final Value<bool> isAlarmMode;
  final Value<bool> isCompleted;
  final Value<int> updatedAtUtc;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const PriorityMockAlertsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.reminderMinutes = const Value.absent(),
    this.daysMask = const Value.absent(),
    this.isAlarmMode = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PriorityMockAlertsCompanion.insert({
    required String id,
    required String title,
    this.reminderMinutes = const Value.absent(),
    this.daysMask = const Value.absent(),
    this.isAlarmMode = const Value.absent(),
    this.isCompleted = const Value.absent(),
    required int updatedAtUtc,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<PriorityMockAlertRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? reminderMinutes,
    Expression<int>? daysMask,
    Expression<bool>? isAlarmMode,
    Expression<bool>? isCompleted,
    Expression<int>? updatedAtUtc,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (reminderMinutes != null) 'reminder_minutes': reminderMinutes,
      if (daysMask != null) 'days_mask': daysMask,
      if (isAlarmMode != null) 'is_alarm_mode': isAlarmMode,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PriorityMockAlertsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<int>? reminderMinutes,
    Value<int?>? daysMask,
    Value<bool>? isAlarmMode,
    Value<bool>? isCompleted,
    Value<int>? updatedAtUtc,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PriorityMockAlertsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      reminderMinutes: reminderMinutes ?? this.reminderMinutes,
      daysMask: daysMask ?? this.daysMask,
      isAlarmMode: isAlarmMode ?? this.isAlarmMode,
      isCompleted: isCompleted ?? this.isCompleted,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (reminderMinutes.present) {
      map['reminder_minutes'] = Variable<int>(reminderMinutes.value);
    }
    if (daysMask.present) {
      map['days_mask'] = Variable<int>(daysMask.value);
    }
    if (isAlarmMode.present) {
      map['is_alarm_mode'] = Variable<bool>(isAlarmMode.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PriorityMockAlertsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('reminderMinutes: $reminderMinutes, ')
          ..write('daysMask: $daysMask, ')
          ..write('isAlarmMode: $isAlarmMode, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $HabitsTable habits = $HabitsTable(this);
  late final $HabitLogsTable habitLogs = $HabitLogsTable(this);
  late final $AppSettingsTableTable appSettingsTable = $AppSettingsTableTable(
    this,
  );
  late final $SubjectsTable subjects = $SubjectsTable(this);
  late final $ChaptersTable chapters = $ChaptersTable(this);
  late final $TimeSessionsTable timeSessions = $TimeSessionsTable(this);
  late final $TestAttemptsTable testAttempts = $TestAttemptsTable(this);
  late final $ErrorNotesTable errorNotes = $ErrorNotesTable(this);
  late final $ExercisesTable exercises = $ExercisesTable(this);
  late final $WorkoutSessionsTable workoutSessions = $WorkoutSessionsTable(
    this,
  );
  late final $SetEntriesTable setEntries = $SetEntriesTable(this);
  late final $ExamGoalsTable examGoals = $ExamGoalsTable(this);
  late final $ExamPhasesTable examPhases = $ExamPhasesTable(this);
  late final $TimeBlocksTable timeBlocks = $TimeBlocksTable(this);
  late final $PeriodReviewsTable periodReviews = $PeriodReviewsTable(this);
  late final $HabitTemplatesTable habitTemplates = $HabitTemplatesTable(this);
  late final $DeviceStateTableTable deviceStateTable = $DeviceStateTableTable(
    this,
  );
  late final $SyncCursorsTable syncCursors = $SyncCursorsTable(this);
  late final $TimerStatesTable timerStates = $TimerStatesTable(this);
  late final $ReminderHealthLogsTable reminderHealthLogs =
      $ReminderHealthLogsTable(this);
  late final $StudyDoubtsTable studyDoubts = $StudyDoubtsTable(this);
  late final $PriorityMockAlertsTable priorityMockAlerts =
      $PriorityMockAlertsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    categories,
    habits,
    habitLogs,
    appSettingsTable,
    subjects,
    chapters,
    timeSessions,
    testAttempts,
    errorNotes,
    exercises,
    workoutSessions,
    setEntries,
    examGoals,
    examPhases,
    timeBlocks,
    periodReviews,
    habitTemplates,
    deviceStateTable,
    syncCursors,
    timerStates,
    reminderHealthLogs,
    studyDoubts,
    priorityMockAlerts,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'categories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('habits', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'habits',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('habit_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'subjects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('chapters', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'habits',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('time_sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'subjects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('time_sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'test_attempts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('error_notes', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'subjects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('error_notes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workout_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('set_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('set_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'exam_goals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exam_phases', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'habits',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('time_blocks', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'habits',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('timer_states', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  required String name,
  required int colorValue,
  required String iconKey,
  Value<double> sortOrder,
  Value<double> weight,
  Value<int> rowid,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<String> name,
  Value<int> colorValue,
  Value<String> iconKey,
  Value<double> sortOrder,
  Value<double> weight,
  Value<int> rowid,
});

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$HabitsTable, List<HabitRow>> _habitsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.habits,
    aliasName: 'categories__id__habits__category_id',
  );

  $$HabitsTableProcessedTableManager get habitsRefs {
    final manager = $$HabitsTableTableManager(
      $_db,
      $_db.habits,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_habitsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> habitsRefs(
    Expression<bool> Function($$HabitsTableFilterComposer f) f,
  ) {
    final $$HabitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableFilterComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<double> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  Expression<T> habitsRefs<T extends Object>(
    Expression<T> Function($$HabitsTableAnnotationComposer a) f,
  ) {
    final $$HabitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableAnnotationComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          CategoryRow,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (CategoryRow, $$CategoriesTableReferences),
          CategoryRow,
          PrefetchHooks Function({bool habitsRefs})
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<double> weight = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                name: name,
                colorValue: colorValue,
                iconKey: iconKey,
                sortOrder: sortOrder,
                weight: weight,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String name,
                required int colorValue,
                required String iconKey,
                Value<double> sortOrder = const Value.absent(),
                Value<double> weight = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                name: name,
                colorValue: colorValue,
                iconKey: iconKey,
                sortOrder: sortOrder,
                weight: weight,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, CategoryRow>(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({habitsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (habitsRefs) db.habits],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (habitsRefs)
                    await $_getPrefetchedDataByColumns<
                      CategoryRow,
                      $CategoriesTable,
                      HabitRow,
                      $HabitsTable
                    >(
                      currentTable: table,
                      referencedTable: $$CategoriesTableReferences
                          ._habitsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CategoriesTableReferences(db, table, p0).habitsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'category_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      CategoryRow,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (CategoryRow, $$CategoriesTableReferences),
      CategoryRow,
      PrefetchHooks Function({bool habitsRefs})
    >;
typedef $$HabitsTableCreateCompanionBuilder = HabitsCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  required String name,
  Value<String?> description,
  required String iconKey,
  required int colorValue,
  Value<String?> categoryId,
  Value<List<String>> tags,
  Value<TrackingMode> trackingMode,
  Value<GoalDirection> goalDirection,
  Value<double> targetValue,
  Value<String?> unit,
  Value<List<double>> quickIncrements,
  Value<String> scheduleVersionsJson,
  required String startDate,
  Value<String?> endDate,
  Value<String?> pausedFrom,
  Value<String?> pausedUntil,
  Value<bool> isArchived,
  Value<String> remindersJson,
  Value<String?> streakRuleOverrideJson,
  Value<double> sortOrder,
  Value<String?> checklistItemsJson,
  Value<String?> choiceOptionsJson,
  Value<int> ratingScale,
  Value<String?> measurementRangeJson,
  Value<int?> monthlyGoalDays,
  Value<String?> minimumVersionJson,
  Value<String?> cue,
  Value<String?> followOnHabitId,
  Value<String?> linkedSourcesJson,
  Value<int> rowid,
});
typedef $$HabitsTableUpdateCompanionBuilder = HabitsCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<String> name,
  Value<String?> description,
  Value<String> iconKey,
  Value<int> colorValue,
  Value<String?> categoryId,
  Value<List<String>> tags,
  Value<TrackingMode> trackingMode,
  Value<GoalDirection> goalDirection,
  Value<double> targetValue,
  Value<String?> unit,
  Value<List<double>> quickIncrements,
  Value<String> scheduleVersionsJson,
  Value<String> startDate,
  Value<String?> endDate,
  Value<String?> pausedFrom,
  Value<String?> pausedUntil,
  Value<bool> isArchived,
  Value<String> remindersJson,
  Value<String?> streakRuleOverrideJson,
  Value<double> sortOrder,
  Value<String?> checklistItemsJson,
  Value<String?> choiceOptionsJson,
  Value<int> ratingScale,
  Value<String?> measurementRangeJson,
  Value<int?> monthlyGoalDays,
  Value<String?> minimumVersionJson,
  Value<String?> cue,
  Value<String?> followOnHabitId,
  Value<String?> linkedSourcesJson,
  Value<int> rowid,
});

final class $$HabitsTableReferences
    extends BaseReferences<_$AppDatabase, $HabitsTable, HabitRow> {
  $$HabitsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('habits__category_id__categories__id');

  $$CategoriesTableProcessedTableManager? get categoryId {
    final $_column = $_itemColumn<String>('category_id');
    if ($_column == null) return null;
    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$HabitLogsTable, List<HabitLogRow>>
  _habitLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.habitLogs,
    aliasName: 'habits__id__habit_logs__habit_id',
  );

  $$HabitLogsTableProcessedTableManager get habitLogsRefs {
    final manager = $$HabitLogsTableTableManager(
      $_db,
      $_db.habitLogs,
    ).filter((f) => f.habitId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_habitLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TimeSessionsTable, List<TimeSessionRow>>
  _timeSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.timeSessions,
    aliasName: 'habits__id__time_sessions__habit_id',
  );

  $$TimeSessionsTableProcessedTableManager get timeSessionsRefs {
    final manager = $$TimeSessionsTableTableManager(
      $_db,
      $_db.timeSessions,
    ).filter((f) => f.habitId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_timeSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TimeBlocksTable, List<TimeBlockRow>>
  _timeBlocksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.timeBlocks,
    aliasName: 'habits__id__time_blocks__linked_habit_id',
  );

  $$TimeBlocksTableProcessedTableManager get timeBlocksRefs {
    final manager = $$TimeBlocksTableTableManager(
      $_db,
      $_db.timeBlocks,
    ).filter((f) => f.linkedHabitId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_timeBlocksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TimerStatesTable, List<TimerStateRow>>
  _timerStatesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.timerStates,
    aliasName: 'habits__id__timer_states__habit_id',
  );

  $$TimerStatesTableProcessedTableManager get timerStatesRefs {
    final manager = $$TimerStatesTableTableManager(
      $_db,
      $_db.timerStates,
    ).filter((f) => f.habitId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_timerStatesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HabitsTableFilterComposer
    extends Composer<_$AppDatabase, $HabitsTable> {
  $$HabitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get tags =>
      $composableBuilder(
        column: $table.tags,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<TrackingMode, TrackingMode, String>
  get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<GoalDirection, GoalDirection, String>
  get goalDirection => $composableBuilder(
    column: $table.goalDirection,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get targetValue => $composableBuilder(
    column: $table.targetValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<double>, List<double>, String>
  get quickIncrements => $composableBuilder(
    column: $table.quickIncrements,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get scheduleVersionsJson => $composableBuilder(
    column: $table.scheduleVersionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pausedFrom => $composableBuilder(
    column: $table.pausedFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pausedUntil => $composableBuilder(
    column: $table.pausedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remindersJson => $composableBuilder(
    column: $table.remindersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get streakRuleOverrideJson => $composableBuilder(
    column: $table.streakRuleOverrideJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checklistItemsJson => $composableBuilder(
    column: $table.checklistItemsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get choiceOptionsJson => $composableBuilder(
    column: $table.choiceOptionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ratingScale => $composableBuilder(
    column: $table.ratingScale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get measurementRangeJson => $composableBuilder(
    column: $table.measurementRangeJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthlyGoalDays => $composableBuilder(
    column: $table.monthlyGoalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get minimumVersionJson => $composableBuilder(
    column: $table.minimumVersionJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cue => $composableBuilder(
    column: $table.cue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get followOnHabitId => $composableBuilder(
    column: $table.followOnHabitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedSourcesJson => $composableBuilder(
    column: $table.linkedSourcesJson,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> habitLogsRefs(
    Expression<bool> Function($$HabitLogsTableFilterComposer f) f,
  ) {
    final $$HabitLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.habitLogs,
      getReferencedColumn: (t) => t.habitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitLogsTableFilterComposer(
            $db: $db,
            $table: $db.habitLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> timeSessionsRefs(
    Expression<bool> Function($$TimeSessionsTableFilterComposer f) f,
  ) {
    final $$TimeSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timeSessions,
      getReferencedColumn: (t) => t.habitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimeSessionsTableFilterComposer(
            $db: $db,
            $table: $db.timeSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> timeBlocksRefs(
    Expression<bool> Function($$TimeBlocksTableFilterComposer f) f,
  ) {
    final $$TimeBlocksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timeBlocks,
      getReferencedColumn: (t) => t.linkedHabitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimeBlocksTableFilterComposer(
            $db: $db,
            $table: $db.timeBlocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> timerStatesRefs(
    Expression<bool> Function($$TimerStatesTableFilterComposer f) f,
  ) {
    final $$TimerStatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerStates,
      getReferencedColumn: (t) => t.habitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerStatesTableFilterComposer(
            $db: $db,
            $table: $db.timerStates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HabitsTableOrderingComposer
    extends Composer<_$AppDatabase, $HabitsTable> {
  $$HabitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalDirection => $composableBuilder(
    column: $table.goalDirection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetValue => $composableBuilder(
    column: $table.targetValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quickIncrements => $composableBuilder(
    column: $table.quickIncrements,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleVersionsJson => $composableBuilder(
    column: $table.scheduleVersionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pausedFrom => $composableBuilder(
    column: $table.pausedFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pausedUntil => $composableBuilder(
    column: $table.pausedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remindersJson => $composableBuilder(
    column: $table.remindersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get streakRuleOverrideJson => $composableBuilder(
    column: $table.streakRuleOverrideJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checklistItemsJson => $composableBuilder(
    column: $table.checklistItemsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get choiceOptionsJson => $composableBuilder(
    column: $table.choiceOptionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ratingScale => $composableBuilder(
    column: $table.ratingScale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurementRangeJson => $composableBuilder(
    column: $table.measurementRangeJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthlyGoalDays => $composableBuilder(
    column: $table.monthlyGoalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get minimumVersionJson => $composableBuilder(
    column: $table.minimumVersionJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cue => $composableBuilder(
    column: $table.cue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get followOnHabitId => $composableBuilder(
    column: $table.followOnHabitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedSourcesJson => $composableBuilder(
    column: $table.linkedSourcesJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HabitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HabitsTable> {
  $$HabitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TrackingMode, String> get trackingMode =>
      $composableBuilder(
        column: $table.trackingMode,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<GoalDirection, String> get goalDirection =>
      $composableBuilder(
        column: $table.goalDirection,
        builder: (column) => column,
      );

  GeneratedColumn<double> get targetValue => $composableBuilder(
    column: $table.targetValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<double>, String> get quickIncrements =>
      $composableBuilder(
        column: $table.quickIncrements,
        builder: (column) => column,
      );

  GeneratedColumn<String> get scheduleVersionsJson => $composableBuilder(
    column: $table.scheduleVersionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get pausedFrom => $composableBuilder(
    column: $table.pausedFrom,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pausedUntil => $composableBuilder(
    column: $table.pausedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remindersJson => $composableBuilder(
    column: $table.remindersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get streakRuleOverrideJson => $composableBuilder(
    column: $table.streakRuleOverrideJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get checklistItemsJson => $composableBuilder(
    column: $table.checklistItemsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get choiceOptionsJson => $composableBuilder(
    column: $table.choiceOptionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ratingScale => $composableBuilder(
    column: $table.ratingScale,
    builder: (column) => column,
  );

  GeneratedColumn<String> get measurementRangeJson => $composableBuilder(
    column: $table.measurementRangeJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get monthlyGoalDays => $composableBuilder(
    column: $table.monthlyGoalDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get minimumVersionJson => $composableBuilder(
    column: $table.minimumVersionJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cue =>
      $composableBuilder(column: $table.cue, builder: (column) => column);

  GeneratedColumn<String> get followOnHabitId => $composableBuilder(
    column: $table.followOnHabitId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedSourcesJson => $composableBuilder(
    column: $table.linkedSourcesJson,
    builder: (column) => column,
  );

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> habitLogsRefs<T extends Object>(
    Expression<T> Function($$HabitLogsTableAnnotationComposer a) f,
  ) {
    final $$HabitLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.habitLogs,
      getReferencedColumn: (t) => t.habitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.habitLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> timeSessionsRefs<T extends Object>(
    Expression<T> Function($$TimeSessionsTableAnnotationComposer a) f,
  ) {
    final $$TimeSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timeSessions,
      getReferencedColumn: (t) => t.habitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimeSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.timeSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> timeBlocksRefs<T extends Object>(
    Expression<T> Function($$TimeBlocksTableAnnotationComposer a) f,
  ) {
    final $$TimeBlocksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timeBlocks,
      getReferencedColumn: (t) => t.linkedHabitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimeBlocksTableAnnotationComposer(
            $db: $db,
            $table: $db.timeBlocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> timerStatesRefs<T extends Object>(
    Expression<T> Function($$TimerStatesTableAnnotationComposer a) f,
  ) {
    final $$TimerStatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerStates,
      getReferencedColumn: (t) => t.habitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerStatesTableAnnotationComposer(
            $db: $db,
            $table: $db.timerStates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HabitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HabitsTable,
          HabitRow,
          $$HabitsTableFilterComposer,
          $$HabitsTableOrderingComposer,
          $$HabitsTableAnnotationComposer,
          $$HabitsTableCreateCompanionBuilder,
          $$HabitsTableUpdateCompanionBuilder,
          (HabitRow, $$HabitsTableReferences),
          HabitRow,
          PrefetchHooks Function({
            bool categoryId,
            bool habitLogsRefs,
            bool timeSessionsRefs,
            bool timeBlocksRefs,
            bool timerStatesRefs,
          })
        > {
  $$HabitsTableTableManager(_$AppDatabase db, $HabitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HabitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HabitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HabitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<List<String>> tags = const Value.absent(),
                Value<TrackingMode> trackingMode = const Value.absent(),
                Value<GoalDirection> goalDirection = const Value.absent(),
                Value<double> targetValue = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<List<double>> quickIncrements = const Value.absent(),
                Value<String> scheduleVersionsJson = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String?> endDate = const Value.absent(),
                Value<String?> pausedFrom = const Value.absent(),
                Value<String?> pausedUntil = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<String> remindersJson = const Value.absent(),
                Value<String?> streakRuleOverrideJson = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<String?> checklistItemsJson = const Value.absent(),
                Value<String?> choiceOptionsJson = const Value.absent(),
                Value<int> ratingScale = const Value.absent(),
                Value<String?> measurementRangeJson = const Value.absent(),
                Value<int?> monthlyGoalDays = const Value.absent(),
                Value<String?> minimumVersionJson = const Value.absent(),
                Value<String?> cue = const Value.absent(),
                Value<String?> followOnHabitId = const Value.absent(),
                Value<String?> linkedSourcesJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HabitsCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                name: name,
                description: description,
                iconKey: iconKey,
                colorValue: colorValue,
                categoryId: categoryId,
                tags: tags,
                trackingMode: trackingMode,
                goalDirection: goalDirection,
                targetValue: targetValue,
                unit: unit,
                quickIncrements: quickIncrements,
                scheduleVersionsJson: scheduleVersionsJson,
                startDate: startDate,
                endDate: endDate,
                pausedFrom: pausedFrom,
                pausedUntil: pausedUntil,
                isArchived: isArchived,
                remindersJson: remindersJson,
                streakRuleOverrideJson: streakRuleOverrideJson,
                sortOrder: sortOrder,
                checklistItemsJson: checklistItemsJson,
                choiceOptionsJson: choiceOptionsJson,
                ratingScale: ratingScale,
                measurementRangeJson: measurementRangeJson,
                monthlyGoalDays: monthlyGoalDays,
                minimumVersionJson: minimumVersionJson,
                cue: cue,
                followOnHabitId: followOnHabitId,
                linkedSourcesJson: linkedSourcesJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                required String iconKey,
                required int colorValue,
                Value<String?> categoryId = const Value.absent(),
                Value<List<String>> tags = const Value.absent(),
                Value<TrackingMode> trackingMode = const Value.absent(),
                Value<GoalDirection> goalDirection = const Value.absent(),
                Value<double> targetValue = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<List<double>> quickIncrements = const Value.absent(),
                Value<String> scheduleVersionsJson = const Value.absent(),
                required String startDate,
                Value<String?> endDate = const Value.absent(),
                Value<String?> pausedFrom = const Value.absent(),
                Value<String?> pausedUntil = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<String> remindersJson = const Value.absent(),
                Value<String?> streakRuleOverrideJson = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<String?> checklistItemsJson = const Value.absent(),
                Value<String?> choiceOptionsJson = const Value.absent(),
                Value<int> ratingScale = const Value.absent(),
                Value<String?> measurementRangeJson = const Value.absent(),
                Value<int?> monthlyGoalDays = const Value.absent(),
                Value<String?> minimumVersionJson = const Value.absent(),
                Value<String?> cue = const Value.absent(),
                Value<String?> followOnHabitId = const Value.absent(),
                Value<String?> linkedSourcesJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HabitsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                name: name,
                description: description,
                iconKey: iconKey,
                colorValue: colorValue,
                categoryId: categoryId,
                tags: tags,
                trackingMode: trackingMode,
                goalDirection: goalDirection,
                targetValue: targetValue,
                unit: unit,
                quickIncrements: quickIncrements,
                scheduleVersionsJson: scheduleVersionsJson,
                startDate: startDate,
                endDate: endDate,
                pausedFrom: pausedFrom,
                pausedUntil: pausedUntil,
                isArchived: isArchived,
                remindersJson: remindersJson,
                streakRuleOverrideJson: streakRuleOverrideJson,
                sortOrder: sortOrder,
                checklistItemsJson: checklistItemsJson,
                choiceOptionsJson: choiceOptionsJson,
                ratingScale: ratingScale,
                measurementRangeJson: measurementRangeJson,
                monthlyGoalDays: monthlyGoalDays,
                minimumVersionJson: minimumVersionJson,
                cue: cue,
                followOnHabitId: followOnHabitId,
                linkedSourcesJson: linkedSourcesJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HabitsTable, HabitRow>(table),
                  $$HabitsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoryId = false,
                habitLogsRefs = false,
                timeSessionsRefs = false,
                timeBlocksRefs = false,
                timerStatesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (habitLogsRefs) db.habitLogs,
                    if (timeSessionsRefs) db.timeSessions,
                    if (timeBlocksRefs) db.timeBlocks,
                    if (timerStatesRefs) db.timerStates,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$HabitsTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$HabitsTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (habitLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          HabitRow,
                          $HabitsTable,
                          HabitLogRow,
                          $HabitLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$HabitsTableReferences
                              ._habitLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HabitsTableReferences(
                                db,
                                table,
                                p0,
                              ).habitLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'habit_id',
                          typedResults: items,
                        ),
                      if (timeSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          HabitRow,
                          $HabitsTable,
                          TimeSessionRow,
                          $TimeSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$HabitsTableReferences
                              ._timeSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HabitsTableReferences(
                                db,
                                table,
                                p0,
                              ).timeSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'habit_id',
                          typedResults: items,
                        ),
                      if (timeBlocksRefs)
                        await $_getPrefetchedDataByColumns<
                          HabitRow,
                          $HabitsTable,
                          TimeBlockRow,
                          $TimeBlocksTable
                        >(
                          currentTable: table,
                          referencedTable: $$HabitsTableReferences
                              ._timeBlocksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HabitsTableReferences(
                                db,
                                table,
                                p0,
                              ).timeBlocksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'linked_habit_id',
                          typedResults: items,
                        ),
                      if (timerStatesRefs)
                        await $_getPrefetchedDataByColumns<
                          HabitRow,
                          $HabitsTable,
                          TimerStateRow,
                          $TimerStatesTable
                        >(
                          currentTable: table,
                          referencedTable: $$HabitsTableReferences
                              ._timerStatesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HabitsTableReferences(
                                db,
                                table,
                                p0,
                              ).timerStatesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'habit_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$HabitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HabitsTable,
      HabitRow,
      $$HabitsTableFilterComposer,
      $$HabitsTableOrderingComposer,
      $$HabitsTableAnnotationComposer,
      $$HabitsTableCreateCompanionBuilder,
      $$HabitsTableUpdateCompanionBuilder,
      (HabitRow, $$HabitsTableReferences),
      HabitRow,
      PrefetchHooks Function({
        bool categoryId,
        bool habitLogsRefs,
        bool timeSessionsRefs,
        bool timeBlocksRefs,
        bool timerStatesRefs,
      })
    >;
typedef $$HabitLogsTableCreateCompanionBuilder = HabitLogsCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  required String habitId,
  required String dateKey,
  Value<double> value,
  Value<LogStatus> status,
  Value<double> targetSnapshot,
  Value<GoalDirection> directionSnapshot,
  Value<String?> note,
  Value<int?> mood,
  Value<int?> completedAt,
  Value<String?> checklistStateJson,
  Value<String?> choiceKey,
  Value<String?> textValue,
  Value<int?> rating,
  Value<int> rowid,
});
typedef $$HabitLogsTableUpdateCompanionBuilder = HabitLogsCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<String> habitId,
  Value<String> dateKey,
  Value<double> value,
  Value<LogStatus> status,
  Value<double> targetSnapshot,
  Value<GoalDirection> directionSnapshot,
  Value<String?> note,
  Value<int?> mood,
  Value<int?> completedAt,
  Value<String?> checklistStateJson,
  Value<String?> choiceKey,
  Value<String?> textValue,
  Value<int?> rating,
  Value<int> rowid,
});

final class $$HabitLogsTableReferences
    extends BaseReferences<_$AppDatabase, $HabitLogsTable, HabitLogRow> {
  $$HabitLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $HabitsTable _habitIdTable(_$AppDatabase db) =>
      db.habits.createAlias('habit_logs__habit_id__habits__id');

  $$HabitsTableProcessedTableManager get habitId {
    final $_column = $_itemColumn<String>('habit_id')!;

    final manager = $$HabitsTableTableManager(
      $_db,
      $_db.habits,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_habitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HabitLogsTableFilterComposer
    extends Composer<_$AppDatabase, $HabitLogsTable> {
  $$HabitLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LogStatus, LogStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get targetSnapshot => $composableBuilder(
    column: $table.targetSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<GoalDirection, GoalDirection, String>
  get directionSnapshot => $composableBuilder(
    column: $table.directionSnapshot,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checklistStateJson => $composableBuilder(
    column: $table.checklistStateJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get choiceKey => $composableBuilder(
    column: $table.choiceKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textValue => $composableBuilder(
    column: $table.textValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  $$HabitsTableFilterComposer get habitId {
    final $$HabitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableFilterComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HabitLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $HabitLogsTable> {
  $$HabitLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetSnapshot => $composableBuilder(
    column: $table.targetSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get directionSnapshot => $composableBuilder(
    column: $table.directionSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checklistStateJson => $composableBuilder(
    column: $table.checklistStateJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get choiceKey => $composableBuilder(
    column: $table.choiceKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textValue => $composableBuilder(
    column: $table.textValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  $$HabitsTableOrderingComposer get habitId {
    final $$HabitsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableOrderingComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HabitLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HabitLogsTable> {
  $$HabitLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LogStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get targetSnapshot => $composableBuilder(
    column: $table.targetSnapshot,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<GoalDirection, String>
  get directionSnapshot => $composableBuilder(
    column: $table.directionSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checklistStateJson => $composableBuilder(
    column: $table.checklistStateJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get choiceKey =>
      $composableBuilder(column: $table.choiceKey, builder: (column) => column);

  GeneratedColumn<String> get textValue =>
      $composableBuilder(column: $table.textValue, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  $$HabitsTableAnnotationComposer get habitId {
    final $$HabitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableAnnotationComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HabitLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HabitLogsTable,
          HabitLogRow,
          $$HabitLogsTableFilterComposer,
          $$HabitLogsTableOrderingComposer,
          $$HabitLogsTableAnnotationComposer,
          $$HabitLogsTableCreateCompanionBuilder,
          $$HabitLogsTableUpdateCompanionBuilder,
          (HabitLogRow, $$HabitLogsTableReferences),
          HabitLogRow,
          PrefetchHooks Function({bool habitId})
        > {
  $$HabitLogsTableTableManager(_$AppDatabase db, $HabitLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HabitLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HabitLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HabitLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> habitId = const Value.absent(),
                Value<String> dateKey = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<LogStatus> status = const Value.absent(),
                Value<double> targetSnapshot = const Value.absent(),
                Value<GoalDirection> directionSnapshot = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> mood = const Value.absent(),
                Value<int?> completedAt = const Value.absent(),
                Value<String?> checklistStateJson = const Value.absent(),
                Value<String?> choiceKey = const Value.absent(),
                Value<String?> textValue = const Value.absent(),
                Value<int?> rating = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HabitLogsCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                habitId: habitId,
                dateKey: dateKey,
                value: value,
                status: status,
                targetSnapshot: targetSnapshot,
                directionSnapshot: directionSnapshot,
                note: note,
                mood: mood,
                completedAt: completedAt,
                checklistStateJson: checklistStateJson,
                choiceKey: choiceKey,
                textValue: textValue,
                rating: rating,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String habitId,
                required String dateKey,
                Value<double> value = const Value.absent(),
                Value<LogStatus> status = const Value.absent(),
                Value<double> targetSnapshot = const Value.absent(),
                Value<GoalDirection> directionSnapshot = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> mood = const Value.absent(),
                Value<int?> completedAt = const Value.absent(),
                Value<String?> checklistStateJson = const Value.absent(),
                Value<String?> choiceKey = const Value.absent(),
                Value<String?> textValue = const Value.absent(),
                Value<int?> rating = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HabitLogsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                habitId: habitId,
                dateKey: dateKey,
                value: value,
                status: status,
                targetSnapshot: targetSnapshot,
                directionSnapshot: directionSnapshot,
                note: note,
                mood: mood,
                completedAt: completedAt,
                checklistStateJson: checklistStateJson,
                choiceKey: choiceKey,
                textValue: textValue,
                rating: rating,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HabitLogsTable, HabitLogRow>(table),
                  $$HabitLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({habitId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (habitId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.habitId,
                        referencedTable: $$HabitLogsTableReferences
                            ._habitIdTable(db),
                        referencedColumn: $$HabitLogsTableReferences
                            ._habitIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$HabitLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HabitLogsTable,
      HabitLogRow,
      $$HabitLogsTableFilterComposer,
      $$HabitLogsTableOrderingComposer,
      $$HabitLogsTableAnnotationComposer,
      $$HabitLogsTableCreateCompanionBuilder,
      $$HabitLogsTableUpdateCompanionBuilder,
      (HabitLogRow, $$HabitLogsTableReferences),
      HabitLogRow,
      PrefetchHooks Function({bool habitId})
    >;
typedef $$AppSettingsTableTableCreateCompanionBuilder =
    AppSettingsTableCompanion Function({
      required String id,
      required int updatedAt,
      Value<int?> deletedAt,
      required String deviceId,
      Value<bool> isDirty,
      Value<AppThemeMode> themeMode,
      Value<int> accentColor,
      Value<int?> primaryColor,
      Value<int?> backgroundColorOverride,
      Value<String> fontFamilyKey,
      Value<double> textScale,
      Value<CardStyle> cardStyle,
      Value<double> cornerRadius,
      Value<ViewMode> defaultViewMode,
      Value<HabitGroupBy> groupBy,
      Value<int> weekStartsOn,
      Value<int> dayRolloverHour,
      Value<int> backfillWindowDays,
      Value<bool> haptics,
      Value<bool> reduceMotion,
      Value<int> allowedRestDaysPerWeek,
      Value<int> freezeEarnEveryNCompletions,
      Value<int> freezeMaxBalance,
      Value<bool> autoPromptFreeze,
      Value<double> perfectDayThreshold,
      Value<bool> partialCreditScoring,
      Value<int?> quietHoursStart,
      Value<int?> quietHoursEnd,
      Value<int?> eveningNudgeTime,
      Value<int> weeklyReviewDay,
      Value<int> weeklyReviewTime,
      Value<int> defaultSnoozeMinutes,
      Value<bool> closeToTray,
      Value<bool> launchAtStartup,
      Value<String> shortcutOverridesJson,
      Value<String> dashboardLayoutJson,
      Value<bool> pointsAndBadgesEnabled,
      Value<int> rowid,
    });
typedef $$AppSettingsTableTableUpdateCompanionBuilder =
    AppSettingsTableCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int?> deletedAt,
      Value<String> deviceId,
      Value<bool> isDirty,
      Value<AppThemeMode> themeMode,
      Value<int> accentColor,
      Value<int?> primaryColor,
      Value<int?> backgroundColorOverride,
      Value<String> fontFamilyKey,
      Value<double> textScale,
      Value<CardStyle> cardStyle,
      Value<double> cornerRadius,
      Value<ViewMode> defaultViewMode,
      Value<HabitGroupBy> groupBy,
      Value<int> weekStartsOn,
      Value<int> dayRolloverHour,
      Value<int> backfillWindowDays,
      Value<bool> haptics,
      Value<bool> reduceMotion,
      Value<int> allowedRestDaysPerWeek,
      Value<int> freezeEarnEveryNCompletions,
      Value<int> freezeMaxBalance,
      Value<bool> autoPromptFreeze,
      Value<double> perfectDayThreshold,
      Value<bool> partialCreditScoring,
      Value<int?> quietHoursStart,
      Value<int?> quietHoursEnd,
      Value<int?> eveningNudgeTime,
      Value<int> weeklyReviewDay,
      Value<int> weeklyReviewTime,
      Value<int> defaultSnoozeMinutes,
      Value<bool> closeToTray,
      Value<bool> launchAtStartup,
      Value<String> shortcutOverridesJson,
      Value<String> dashboardLayoutJson,
      Value<bool> pointsAndBadgesEnabled,
      Value<int> rowid,
    });

class $$AppSettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AppThemeMode, AppThemeMode, String>
  get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get accentColor => $composableBuilder(
    column: $table.accentColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get primaryColor => $composableBuilder(
    column: $table.primaryColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get backgroundColorOverride => $composableBuilder(
    column: $table.backgroundColorOverride,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fontFamilyKey => $composableBuilder(
    column: $table.fontFamilyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get textScale => $composableBuilder(
    column: $table.textScale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CardStyle, CardStyle, String> get cardStyle =>
      $composableBuilder(
        column: $table.cardStyle,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get cornerRadius => $composableBuilder(
    column: $table.cornerRadius,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ViewMode, ViewMode, String>
  get defaultViewMode => $composableBuilder(
    column: $table.defaultViewMode,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<HabitGroupBy, HabitGroupBy, String>
  get groupBy => $composableBuilder(
    column: $table.groupBy,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get weekStartsOn => $composableBuilder(
    column: $table.weekStartsOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayRolloverHour => $composableBuilder(
    column: $table.dayRolloverHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get backfillWindowDays => $composableBuilder(
    column: $table.backfillWindowDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get haptics => $composableBuilder(
    column: $table.haptics,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reduceMotion => $composableBuilder(
    column: $table.reduceMotion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get allowedRestDaysPerWeek => $composableBuilder(
    column: $table.allowedRestDaysPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get freezeEarnEveryNCompletions => $composableBuilder(
    column: $table.freezeEarnEveryNCompletions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get freezeMaxBalance => $composableBuilder(
    column: $table.freezeMaxBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoPromptFreeze => $composableBuilder(
    column: $table.autoPromptFreeze,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get perfectDayThreshold => $composableBuilder(
    column: $table.perfectDayThreshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get partialCreditScoring => $composableBuilder(
    column: $table.partialCreditScoring,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietHoursStart => $composableBuilder(
    column: $table.quietHoursStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietHoursEnd => $composableBuilder(
    column: $table.quietHoursEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eveningNudgeTime => $composableBuilder(
    column: $table.eveningNudgeTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyReviewDay => $composableBuilder(
    column: $table.weeklyReviewDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyReviewTime => $composableBuilder(
    column: $table.weeklyReviewTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultSnoozeMinutes => $composableBuilder(
    column: $table.defaultSnoozeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get closeToTray => $composableBuilder(
    column: $table.closeToTray,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get launchAtStartup => $composableBuilder(
    column: $table.launchAtStartup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shortcutOverridesJson => $composableBuilder(
    column: $table.shortcutOverridesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dashboardLayoutJson => $composableBuilder(
    column: $table.dashboardLayoutJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pointsAndBadgesEnabled => $composableBuilder(
    column: $table.pointsAndBadgesEnabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accentColor => $composableBuilder(
    column: $table.accentColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get primaryColor => $composableBuilder(
    column: $table.primaryColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get backgroundColorOverride => $composableBuilder(
    column: $table.backgroundColorOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fontFamilyKey => $composableBuilder(
    column: $table.fontFamilyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get textScale => $composableBuilder(
    column: $table.textScale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardStyle => $composableBuilder(
    column: $table.cardStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cornerRadius => $composableBuilder(
    column: $table.cornerRadius,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultViewMode => $composableBuilder(
    column: $table.defaultViewMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get groupBy => $composableBuilder(
    column: $table.groupBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekStartsOn => $composableBuilder(
    column: $table.weekStartsOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayRolloverHour => $composableBuilder(
    column: $table.dayRolloverHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get backfillWindowDays => $composableBuilder(
    column: $table.backfillWindowDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get haptics => $composableBuilder(
    column: $table.haptics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reduceMotion => $composableBuilder(
    column: $table.reduceMotion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get allowedRestDaysPerWeek => $composableBuilder(
    column: $table.allowedRestDaysPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get freezeEarnEveryNCompletions => $composableBuilder(
    column: $table.freezeEarnEveryNCompletions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get freezeMaxBalance => $composableBuilder(
    column: $table.freezeMaxBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoPromptFreeze => $composableBuilder(
    column: $table.autoPromptFreeze,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get perfectDayThreshold => $composableBuilder(
    column: $table.perfectDayThreshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get partialCreditScoring => $composableBuilder(
    column: $table.partialCreditScoring,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietHoursStart => $composableBuilder(
    column: $table.quietHoursStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietHoursEnd => $composableBuilder(
    column: $table.quietHoursEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eveningNudgeTime => $composableBuilder(
    column: $table.eveningNudgeTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyReviewDay => $composableBuilder(
    column: $table.weeklyReviewDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyReviewTime => $composableBuilder(
    column: $table.weeklyReviewTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultSnoozeMinutes => $composableBuilder(
    column: $table.defaultSnoozeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get closeToTray => $composableBuilder(
    column: $table.closeToTray,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get launchAtStartup => $composableBuilder(
    column: $table.launchAtStartup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shortcutOverridesJson => $composableBuilder(
    column: $table.shortcutOverridesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dashboardLayoutJson => $composableBuilder(
    column: $table.dashboardLayoutJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pointsAndBadgesEnabled => $composableBuilder(
    column: $table.pointsAndBadgesEnabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AppThemeMode, String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<int> get accentColor => $composableBuilder(
    column: $table.accentColor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get primaryColor => $composableBuilder(
    column: $table.primaryColor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get backgroundColorOverride => $composableBuilder(
    column: $table.backgroundColorOverride,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fontFamilyKey => $composableBuilder(
    column: $table.fontFamilyKey,
    builder: (column) => column,
  );

  GeneratedColumn<double> get textScale =>
      $composableBuilder(column: $table.textScale, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CardStyle, String> get cardStyle =>
      $composableBuilder(column: $table.cardStyle, builder: (column) => column);

  GeneratedColumn<double> get cornerRadius => $composableBuilder(
    column: $table.cornerRadius,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ViewMode, String> get defaultViewMode =>
      $composableBuilder(
        column: $table.defaultViewMode,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<HabitGroupBy, String> get groupBy =>
      $composableBuilder(column: $table.groupBy, builder: (column) => column);

  GeneratedColumn<int> get weekStartsOn => $composableBuilder(
    column: $table.weekStartsOn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dayRolloverHour => $composableBuilder(
    column: $table.dayRolloverHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get backfillWindowDays => $composableBuilder(
    column: $table.backfillWindowDays,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get haptics =>
      $composableBuilder(column: $table.haptics, builder: (column) => column);

  GeneratedColumn<bool> get reduceMotion => $composableBuilder(
    column: $table.reduceMotion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get allowedRestDaysPerWeek => $composableBuilder(
    column: $table.allowedRestDaysPerWeek,
    builder: (column) => column,
  );

  GeneratedColumn<int> get freezeEarnEveryNCompletions => $composableBuilder(
    column: $table.freezeEarnEveryNCompletions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get freezeMaxBalance => $composableBuilder(
    column: $table.freezeMaxBalance,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoPromptFreeze => $composableBuilder(
    column: $table.autoPromptFreeze,
    builder: (column) => column,
  );

  GeneratedColumn<double> get perfectDayThreshold => $composableBuilder(
    column: $table.perfectDayThreshold,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get partialCreditScoring => $composableBuilder(
    column: $table.partialCreditScoring,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietHoursStart => $composableBuilder(
    column: $table.quietHoursStart,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietHoursEnd => $composableBuilder(
    column: $table.quietHoursEnd,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eveningNudgeTime => $composableBuilder(
    column: $table.eveningNudgeTime,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weeklyReviewDay => $composableBuilder(
    column: $table.weeklyReviewDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weeklyReviewTime => $composableBuilder(
    column: $table.weeklyReviewTime,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultSnoozeMinutes => $composableBuilder(
    column: $table.defaultSnoozeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get closeToTray => $composableBuilder(
    column: $table.closeToTray,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get launchAtStartup => $composableBuilder(
    column: $table.launchAtStartup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get shortcutOverridesJson => $composableBuilder(
    column: $table.shortcutOverridesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dashboardLayoutJson => $composableBuilder(
    column: $table.dashboardLayoutJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pointsAndBadgesEnabled => $composableBuilder(
    column: $table.pointsAndBadgesEnabled,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTableTable,
          AppSettingsRow,
          $$AppSettingsTableTableFilterComposer,
          $$AppSettingsTableTableOrderingComposer,
          $$AppSettingsTableTableAnnotationComposer,
          $$AppSettingsTableTableCreateCompanionBuilder,
          $$AppSettingsTableTableUpdateCompanionBuilder,
          (
            AppSettingsRow,
            BaseReferences<
              _$AppDatabase,
              $AppSettingsTableTable,
              AppSettingsRow
            >,
          ),
          AppSettingsRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableTableManager(
    _$AppDatabase db,
    $AppSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<AppThemeMode> themeMode = const Value.absent(),
                Value<int> accentColor = const Value.absent(),
                Value<int?> primaryColor = const Value.absent(),
                Value<int?> backgroundColorOverride = const Value.absent(),
                Value<String> fontFamilyKey = const Value.absent(),
                Value<double> textScale = const Value.absent(),
                Value<CardStyle> cardStyle = const Value.absent(),
                Value<double> cornerRadius = const Value.absent(),
                Value<ViewMode> defaultViewMode = const Value.absent(),
                Value<HabitGroupBy> groupBy = const Value.absent(),
                Value<int> weekStartsOn = const Value.absent(),
                Value<int> dayRolloverHour = const Value.absent(),
                Value<int> backfillWindowDays = const Value.absent(),
                Value<bool> haptics = const Value.absent(),
                Value<bool> reduceMotion = const Value.absent(),
                Value<int> allowedRestDaysPerWeek = const Value.absent(),
                Value<int> freezeEarnEveryNCompletions = const Value.absent(),
                Value<int> freezeMaxBalance = const Value.absent(),
                Value<bool> autoPromptFreeze = const Value.absent(),
                Value<double> perfectDayThreshold = const Value.absent(),
                Value<bool> partialCreditScoring = const Value.absent(),
                Value<int?> quietHoursStart = const Value.absent(),
                Value<int?> quietHoursEnd = const Value.absent(),
                Value<int?> eveningNudgeTime = const Value.absent(),
                Value<int> weeklyReviewDay = const Value.absent(),
                Value<int> weeklyReviewTime = const Value.absent(),
                Value<int> defaultSnoozeMinutes = const Value.absent(),
                Value<bool> closeToTray = const Value.absent(),
                Value<bool> launchAtStartup = const Value.absent(),
                Value<String> shortcutOverridesJson = const Value.absent(),
                Value<String> dashboardLayoutJson = const Value.absent(),
                Value<bool> pointsAndBadgesEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsTableCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                themeMode: themeMode,
                accentColor: accentColor,
                primaryColor: primaryColor,
                backgroundColorOverride: backgroundColorOverride,
                fontFamilyKey: fontFamilyKey,
                textScale: textScale,
                cardStyle: cardStyle,
                cornerRadius: cornerRadius,
                defaultViewMode: defaultViewMode,
                groupBy: groupBy,
                weekStartsOn: weekStartsOn,
                dayRolloverHour: dayRolloverHour,
                backfillWindowDays: backfillWindowDays,
                haptics: haptics,
                reduceMotion: reduceMotion,
                allowedRestDaysPerWeek: allowedRestDaysPerWeek,
                freezeEarnEveryNCompletions: freezeEarnEveryNCompletions,
                freezeMaxBalance: freezeMaxBalance,
                autoPromptFreeze: autoPromptFreeze,
                perfectDayThreshold: perfectDayThreshold,
                partialCreditScoring: partialCreditScoring,
                quietHoursStart: quietHoursStart,
                quietHoursEnd: quietHoursEnd,
                eveningNudgeTime: eveningNudgeTime,
                weeklyReviewDay: weeklyReviewDay,
                weeklyReviewTime: weeklyReviewTime,
                defaultSnoozeMinutes: defaultSnoozeMinutes,
                closeToTray: closeToTray,
                launchAtStartup: launchAtStartup,
                shortcutOverridesJson: shortcutOverridesJson,
                dashboardLayoutJson: dashboardLayoutJson,
                pointsAndBadgesEnabled: pointsAndBadgesEnabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                Value<AppThemeMode> themeMode = const Value.absent(),
                Value<int> accentColor = const Value.absent(),
                Value<int?> primaryColor = const Value.absent(),
                Value<int?> backgroundColorOverride = const Value.absent(),
                Value<String> fontFamilyKey = const Value.absent(),
                Value<double> textScale = const Value.absent(),
                Value<CardStyle> cardStyle = const Value.absent(),
                Value<double> cornerRadius = const Value.absent(),
                Value<ViewMode> defaultViewMode = const Value.absent(),
                Value<HabitGroupBy> groupBy = const Value.absent(),
                Value<int> weekStartsOn = const Value.absent(),
                Value<int> dayRolloverHour = const Value.absent(),
                Value<int> backfillWindowDays = const Value.absent(),
                Value<bool> haptics = const Value.absent(),
                Value<bool> reduceMotion = const Value.absent(),
                Value<int> allowedRestDaysPerWeek = const Value.absent(),
                Value<int> freezeEarnEveryNCompletions = const Value.absent(),
                Value<int> freezeMaxBalance = const Value.absent(),
                Value<bool> autoPromptFreeze = const Value.absent(),
                Value<double> perfectDayThreshold = const Value.absent(),
                Value<bool> partialCreditScoring = const Value.absent(),
                Value<int?> quietHoursStart = const Value.absent(),
                Value<int?> quietHoursEnd = const Value.absent(),
                Value<int?> eveningNudgeTime = const Value.absent(),
                Value<int> weeklyReviewDay = const Value.absent(),
                Value<int> weeklyReviewTime = const Value.absent(),
                Value<int> defaultSnoozeMinutes = const Value.absent(),
                Value<bool> closeToTray = const Value.absent(),
                Value<bool> launchAtStartup = const Value.absent(),
                Value<String> shortcutOverridesJson = const Value.absent(),
                Value<String> dashboardLayoutJson = const Value.absent(),
                Value<bool> pointsAndBadgesEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsTableCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                themeMode: themeMode,
                accentColor: accentColor,
                primaryColor: primaryColor,
                backgroundColorOverride: backgroundColorOverride,
                fontFamilyKey: fontFamilyKey,
                textScale: textScale,
                cardStyle: cardStyle,
                cornerRadius: cornerRadius,
                defaultViewMode: defaultViewMode,
                groupBy: groupBy,
                weekStartsOn: weekStartsOn,
                dayRolloverHour: dayRolloverHour,
                backfillWindowDays: backfillWindowDays,
                haptics: haptics,
                reduceMotion: reduceMotion,
                allowedRestDaysPerWeek: allowedRestDaysPerWeek,
                freezeEarnEveryNCompletions: freezeEarnEveryNCompletions,
                freezeMaxBalance: freezeMaxBalance,
                autoPromptFreeze: autoPromptFreeze,
                perfectDayThreshold: perfectDayThreshold,
                partialCreditScoring: partialCreditScoring,
                quietHoursStart: quietHoursStart,
                quietHoursEnd: quietHoursEnd,
                eveningNudgeTime: eveningNudgeTime,
                weeklyReviewDay: weeklyReviewDay,
                weeklyReviewTime: weeklyReviewTime,
                defaultSnoozeMinutes: defaultSnoozeMinutes,
                closeToTray: closeToTray,
                launchAtStartup: launchAtStartup,
                shortcutOverridesJson: shortcutOverridesJson,
                dashboardLayoutJson: dashboardLayoutJson,
                pointsAndBadgesEnabled: pointsAndBadgesEnabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTableTable, AppSettingsRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsTableTable,
                    AppSettingsRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTableTable,
      AppSettingsRow,
      $$AppSettingsTableTableFilterComposer,
      $$AppSettingsTableTableOrderingComposer,
      $$AppSettingsTableTableAnnotationComposer,
      $$AppSettingsTableTableCreateCompanionBuilder,
      $$AppSettingsTableTableUpdateCompanionBuilder,
      (
        AppSettingsRow,
        BaseReferences<_$AppDatabase, $AppSettingsTableTable, AppSettingsRow>,
      ),
      AppSettingsRow,
      PrefetchHooks Function()
    >;
typedef $$SubjectsTableCreateCompanionBuilder = SubjectsCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  required String name,
  required int colorValue,
  Value<double> annualHourGoal,
  Value<double> monthlyHourGoal,
  Value<String?> focusNote,
  Value<double> sortOrder,
  Value<int> rowid,
});
typedef $$SubjectsTableUpdateCompanionBuilder = SubjectsCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<String> name,
  Value<int> colorValue,
  Value<double> annualHourGoal,
  Value<double> monthlyHourGoal,
  Value<String?> focusNote,
  Value<double> sortOrder,
  Value<int> rowid,
});

final class $$SubjectsTableReferences
    extends BaseReferences<_$AppDatabase, $SubjectsTable, SubjectRow> {
  $$SubjectsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ChaptersTable, List<ChapterRow>>
  _chaptersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.chapters,
    aliasName: 'subjects__id__chapters__subject_id',
  );

  $$ChaptersTableProcessedTableManager get chaptersRefs {
    final manager = $$ChaptersTableTableManager(
      $_db,
      $_db.chapters,
    ).filter((f) => f.subjectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_chaptersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TimeSessionsTable, List<TimeSessionRow>>
  _timeSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.timeSessions,
    aliasName: 'subjects__id__time_sessions__subject_id',
  );

  $$TimeSessionsTableProcessedTableManager get timeSessionsRefs {
    final manager = $$TimeSessionsTableTableManager(
      $_db,
      $_db.timeSessions,
    ).filter((f) => f.subjectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_timeSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ErrorNotesTable, List<ErrorNoteRow>>
  _errorNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.errorNotes,
    aliasName: 'subjects__id__error_notes__subject_id',
  );

  $$ErrorNotesTableProcessedTableManager get errorNotesRefs {
    final manager = $$ErrorNotesTableTableManager(
      $_db,
      $_db.errorNotes,
    ).filter((f) => f.subjectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_errorNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SubjectsTableFilterComposer
    extends Composer<_$AppDatabase, $SubjectsTable> {
  $$SubjectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get annualHourGoal => $composableBuilder(
    column: $table.annualHourGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get monthlyHourGoal => $composableBuilder(
    column: $table.monthlyHourGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get focusNote => $composableBuilder(
    column: $table.focusNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> chaptersRefs(
    Expression<bool> Function($$ChaptersTableFilterComposer f) f,
  ) {
    final $$ChaptersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chapters,
      getReferencedColumn: (t) => t.subjectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChaptersTableFilterComposer(
            $db: $db,
            $table: $db.chapters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> timeSessionsRefs(
    Expression<bool> Function($$TimeSessionsTableFilterComposer f) f,
  ) {
    final $$TimeSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timeSessions,
      getReferencedColumn: (t) => t.subjectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimeSessionsTableFilterComposer(
            $db: $db,
            $table: $db.timeSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> errorNotesRefs(
    Expression<bool> Function($$ErrorNotesTableFilterComposer f) f,
  ) {
    final $$ErrorNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.errorNotes,
      getReferencedColumn: (t) => t.subjectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ErrorNotesTableFilterComposer(
            $db: $db,
            $table: $db.errorNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SubjectsTableOrderingComposer
    extends Composer<_$AppDatabase, $SubjectsTable> {
  $$SubjectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get annualHourGoal => $composableBuilder(
    column: $table.annualHourGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monthlyHourGoal => $composableBuilder(
    column: $table.monthlyHourGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get focusNote => $composableBuilder(
    column: $table.focusNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubjectsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubjectsTable> {
  $$SubjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get annualHourGoal => $composableBuilder(
    column: $table.annualHourGoal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get monthlyHourGoal => $composableBuilder(
    column: $table.monthlyHourGoal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get focusNote =>
      $composableBuilder(column: $table.focusNote, builder: (column) => column);

  GeneratedColumn<double> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> chaptersRefs<T extends Object>(
    Expression<T> Function($$ChaptersTableAnnotationComposer a) f,
  ) {
    final $$ChaptersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chapters,
      getReferencedColumn: (t) => t.subjectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChaptersTableAnnotationComposer(
            $db: $db,
            $table: $db.chapters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> timeSessionsRefs<T extends Object>(
    Expression<T> Function($$TimeSessionsTableAnnotationComposer a) f,
  ) {
    final $$TimeSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timeSessions,
      getReferencedColumn: (t) => t.subjectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimeSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.timeSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> errorNotesRefs<T extends Object>(
    Expression<T> Function($$ErrorNotesTableAnnotationComposer a) f,
  ) {
    final $$ErrorNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.errorNotes,
      getReferencedColumn: (t) => t.subjectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ErrorNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.errorNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SubjectsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubjectsTable,
          SubjectRow,
          $$SubjectsTableFilterComposer,
          $$SubjectsTableOrderingComposer,
          $$SubjectsTableAnnotationComposer,
          $$SubjectsTableCreateCompanionBuilder,
          $$SubjectsTableUpdateCompanionBuilder,
          (SubjectRow, $$SubjectsTableReferences),
          SubjectRow,
          PrefetchHooks Function({
            bool chaptersRefs,
            bool timeSessionsRefs,
            bool errorNotesRefs,
          })
        > {
  $$SubjectsTableTableManager(_$AppDatabase db, $SubjectsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<double> annualHourGoal = const Value.absent(),
                Value<double> monthlyHourGoal = const Value.absent(),
                Value<String?> focusNote = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubjectsCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                name: name,
                colorValue: colorValue,
                annualHourGoal: annualHourGoal,
                monthlyHourGoal: monthlyHourGoal,
                focusNote: focusNote,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String name,
                required int colorValue,
                Value<double> annualHourGoal = const Value.absent(),
                Value<double> monthlyHourGoal = const Value.absent(),
                Value<String?> focusNote = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubjectsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                name: name,
                colorValue: colorValue,
                annualHourGoal: annualHourGoal,
                monthlyHourGoal: monthlyHourGoal,
                focusNote: focusNote,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SubjectsTable, SubjectRow>(table),
                  $$SubjectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                chaptersRefs = false,
                timeSessionsRefs = false,
                errorNotesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (chaptersRefs) db.chapters,
                    if (timeSessionsRefs) db.timeSessions,
                    if (errorNotesRefs) db.errorNotes,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (chaptersRefs)
                        await $_getPrefetchedDataByColumns<
                          SubjectRow,
                          $SubjectsTable,
                          ChapterRow,
                          $ChaptersTable
                        >(
                          currentTable: table,
                          referencedTable: $$SubjectsTableReferences
                              ._chaptersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SubjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).chaptersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'subject_id',
                          typedResults: items,
                        ),
                      if (timeSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          SubjectRow,
                          $SubjectsTable,
                          TimeSessionRow,
                          $TimeSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SubjectsTableReferences
                              ._timeSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SubjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).timeSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'subject_id',
                          typedResults: items,
                        ),
                      if (errorNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          SubjectRow,
                          $SubjectsTable,
                          ErrorNoteRow,
                          $ErrorNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SubjectsTableReferences
                              ._errorNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SubjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).errorNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'subject_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SubjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubjectsTable,
      SubjectRow,
      $$SubjectsTableFilterComposer,
      $$SubjectsTableOrderingComposer,
      $$SubjectsTableAnnotationComposer,
      $$SubjectsTableCreateCompanionBuilder,
      $$SubjectsTableUpdateCompanionBuilder,
      (SubjectRow, $$SubjectsTableReferences),
      SubjectRow,
      PrefetchHooks Function({
        bool chaptersRefs,
        bool timeSessionsRefs,
        bool errorNotesRefs,
      })
    >;
typedef $$ChaptersTableCreateCompanionBuilder = ChaptersCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  required String subjectId,
  required String name,
  Value<ChapterStatus> status,
  Value<int?> doneAt,
  Value<int> revisionCount,
  Value<int?> nextRevisionAt,
  Value<double> sortOrder,
  Value<int> rowid,
});
typedef $$ChaptersTableUpdateCompanionBuilder = ChaptersCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<String> subjectId,
  Value<String> name,
  Value<ChapterStatus> status,
  Value<int?> doneAt,
  Value<int> revisionCount,
  Value<int?> nextRevisionAt,
  Value<double> sortOrder,
  Value<int> rowid,
});

final class $$ChaptersTableReferences
    extends BaseReferences<_$AppDatabase, $ChaptersTable, ChapterRow> {
  $$ChaptersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SubjectsTable _subjectIdTable(_$AppDatabase db) =>
      db.subjects.createAlias('chapters__subject_id__subjects__id');

  $$SubjectsTableProcessedTableManager get subjectId {
    final $_column = $_itemColumn<String>('subject_id')!;

    final manager = $$SubjectsTableTableManager(
      $_db,
      $_db.subjects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subjectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChaptersTableFilterComposer
    extends Composer<_$AppDatabase, $ChaptersTable> {
  $$ChaptersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ChapterStatus, ChapterStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revisionCount => $composableBuilder(
    column: $table.revisionCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextRevisionAt => $composableBuilder(
    column: $table.nextRevisionAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$SubjectsTableFilterComposer get subjectId {
    final $$SubjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subjectId,
      referencedTable: $db.subjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubjectsTableFilterComposer(
            $db: $db,
            $table: $db.subjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChaptersTableOrderingComposer
    extends Composer<_$AppDatabase, $ChaptersTable> {
  $$ChaptersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revisionCount => $composableBuilder(
    column: $table.revisionCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextRevisionAt => $composableBuilder(
    column: $table.nextRevisionAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$SubjectsTableOrderingComposer get subjectId {
    final $$SubjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subjectId,
      referencedTable: $db.subjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubjectsTableOrderingComposer(
            $db: $db,
            $table: $db.subjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChaptersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChaptersTable> {
  $$ChaptersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ChapterStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);

  GeneratedColumn<int> get revisionCount => $composableBuilder(
    column: $table.revisionCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextRevisionAt => $composableBuilder(
    column: $table.nextRevisionAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$SubjectsTableAnnotationComposer get subjectId {
    final $$SubjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subjectId,
      referencedTable: $db.subjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.subjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChaptersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChaptersTable,
          ChapterRow,
          $$ChaptersTableFilterComposer,
          $$ChaptersTableOrderingComposer,
          $$ChaptersTableAnnotationComposer,
          $$ChaptersTableCreateCompanionBuilder,
          $$ChaptersTableUpdateCompanionBuilder,
          (ChapterRow, $$ChaptersTableReferences),
          ChapterRow,
          PrefetchHooks Function({bool subjectId})
        > {
  $$ChaptersTableTableManager(_$AppDatabase db, $ChaptersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChaptersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChaptersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChaptersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<ChapterStatus> status = const Value.absent(),
                Value<int?> doneAt = const Value.absent(),
                Value<int> revisionCount = const Value.absent(),
                Value<int?> nextRevisionAt = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChaptersCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                subjectId: subjectId,
                name: name,
                status: status,
                doneAt: doneAt,
                revisionCount: revisionCount,
                nextRevisionAt: nextRevisionAt,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String subjectId,
                required String name,
                Value<ChapterStatus> status = const Value.absent(),
                Value<int?> doneAt = const Value.absent(),
                Value<int> revisionCount = const Value.absent(),
                Value<int?> nextRevisionAt = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChaptersCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                subjectId: subjectId,
                name: name,
                status: status,
                doneAt: doneAt,
                revisionCount: revisionCount,
                nextRevisionAt: nextRevisionAt,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChaptersTable, ChapterRow>(table),
                  $$ChaptersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({subjectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (subjectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.subjectId,
                        referencedTable: $$ChaptersTableReferences
                            ._subjectIdTable(db),
                        referencedColumn: $$ChaptersTableReferences
                            ._subjectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ChaptersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChaptersTable,
      ChapterRow,
      $$ChaptersTableFilterComposer,
      $$ChaptersTableOrderingComposer,
      $$ChaptersTableAnnotationComposer,
      $$ChaptersTableCreateCompanionBuilder,
      $$ChaptersTableUpdateCompanionBuilder,
      (ChapterRow, $$ChaptersTableReferences),
      ChapterRow,
      PrefetchHooks Function({bool subjectId})
    >;
typedef $$TimeSessionsTableCreateCompanionBuilder =
    TimeSessionsCompanion Function({
      required String id,
      required int updatedAt,
      Value<int?> deletedAt,
      required String deviceId,
      Value<bool> isDirty,
      Value<String?> habitId,
      required String dateKey,
      required int startAt,
      required int endAt,
      Value<int> breakMinutes,
      Value<int> netSeconds,
      Value<String?> subjectId,
      Value<SessionBlockTag> blockTag,
      Value<int?> focusRating,
      Value<bool> dnd,
      Value<int> pomodoros,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$TimeSessionsTableUpdateCompanionBuilder =
    TimeSessionsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int?> deletedAt,
      Value<String> deviceId,
      Value<bool> isDirty,
      Value<String?> habitId,
      Value<String> dateKey,
      Value<int> startAt,
      Value<int> endAt,
      Value<int> breakMinutes,
      Value<int> netSeconds,
      Value<String?> subjectId,
      Value<SessionBlockTag> blockTag,
      Value<int?> focusRating,
      Value<bool> dnd,
      Value<int> pomodoros,
      Value<String?> note,
      Value<int> rowid,
    });

final class $$TimeSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $TimeSessionsTable, TimeSessionRow> {
  $$TimeSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $HabitsTable _habitIdTable(_$AppDatabase db) =>
      db.habits.createAlias('time_sessions__habit_id__habits__id');

  $$HabitsTableProcessedTableManager? get habitId {
    final $_column = $_itemColumn<String>('habit_id');
    if ($_column == null) return null;
    final manager = $$HabitsTableTableManager(
      $_db,
      $_db.habits,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_habitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SubjectsTable _subjectIdTable(_$AppDatabase db) =>
      db.subjects.createAlias('time_sessions__subject_id__subjects__id');

  $$SubjectsTableProcessedTableManager? get subjectId {
    final $_column = $_itemColumn<String>('subject_id');
    if ($_column == null) return null;
    final manager = $$SubjectsTableTableManager(
      $_db,
      $_db.subjects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subjectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TimeSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $TimeSessionsTable> {
  $$TimeSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get breakMinutes => $composableBuilder(
    column: $table.breakMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netSeconds => $composableBuilder(
    column: $table.netSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SessionBlockTag, SessionBlockTag, String>
  get blockTag => $composableBuilder(
    column: $table.blockTag,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get focusRating => $composableBuilder(
    column: $table.focusRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dnd => $composableBuilder(
    column: $table.dnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pomodoros => $composableBuilder(
    column: $table.pomodoros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$HabitsTableFilterComposer get habitId {
    final $$HabitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableFilterComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SubjectsTableFilterComposer get subjectId {
    final $$SubjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subjectId,
      referencedTable: $db.subjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubjectsTableFilterComposer(
            $db: $db,
            $table: $db.subjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimeSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TimeSessionsTable> {
  $$TimeSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get breakMinutes => $composableBuilder(
    column: $table.breakMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netSeconds => $composableBuilder(
    column: $table.netSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockTag => $composableBuilder(
    column: $table.blockTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get focusRating => $composableBuilder(
    column: $table.focusRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dnd => $composableBuilder(
    column: $table.dnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pomodoros => $composableBuilder(
    column: $table.pomodoros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$HabitsTableOrderingComposer get habitId {
    final $$HabitsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableOrderingComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SubjectsTableOrderingComposer get subjectId {
    final $$SubjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subjectId,
      referencedTable: $db.subjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubjectsTableOrderingComposer(
            $db: $db,
            $table: $db.subjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimeSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TimeSessionsTable> {
  $$TimeSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<int> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<int> get breakMinutes => $composableBuilder(
    column: $table.breakMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netSeconds => $composableBuilder(
    column: $table.netSeconds,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<SessionBlockTag, String> get blockTag =>
      $composableBuilder(column: $table.blockTag, builder: (column) => column);

  GeneratedColumn<int> get focusRating => $composableBuilder(
    column: $table.focusRating,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get dnd =>
      $composableBuilder(column: $table.dnd, builder: (column) => column);

  GeneratedColumn<int> get pomodoros =>
      $composableBuilder(column: $table.pomodoros, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$HabitsTableAnnotationComposer get habitId {
    final $$HabitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableAnnotationComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SubjectsTableAnnotationComposer get subjectId {
    final $$SubjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subjectId,
      referencedTable: $db.subjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.subjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimeSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TimeSessionsTable,
          TimeSessionRow,
          $$TimeSessionsTableFilterComposer,
          $$TimeSessionsTableOrderingComposer,
          $$TimeSessionsTableAnnotationComposer,
          $$TimeSessionsTableCreateCompanionBuilder,
          $$TimeSessionsTableUpdateCompanionBuilder,
          (TimeSessionRow, $$TimeSessionsTableReferences),
          TimeSessionRow,
          PrefetchHooks Function({bool habitId, bool subjectId})
        > {
  $$TimeSessionsTableTableManager(_$AppDatabase db, $TimeSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimeSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimeSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimeSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String?> habitId = const Value.absent(),
                Value<String> dateKey = const Value.absent(),
                Value<int> startAt = const Value.absent(),
                Value<int> endAt = const Value.absent(),
                Value<int> breakMinutes = const Value.absent(),
                Value<int> netSeconds = const Value.absent(),
                Value<String?> subjectId = const Value.absent(),
                Value<SessionBlockTag> blockTag = const Value.absent(),
                Value<int?> focusRating = const Value.absent(),
                Value<bool> dnd = const Value.absent(),
                Value<int> pomodoros = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimeSessionsCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                habitId: habitId,
                dateKey: dateKey,
                startAt: startAt,
                endAt: endAt,
                breakMinutes: breakMinutes,
                netSeconds: netSeconds,
                subjectId: subjectId,
                blockTag: blockTag,
                focusRating: focusRating,
                dnd: dnd,
                pomodoros: pomodoros,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                Value<String?> habitId = const Value.absent(),
                required String dateKey,
                required int startAt,
                required int endAt,
                Value<int> breakMinutes = const Value.absent(),
                Value<int> netSeconds = const Value.absent(),
                Value<String?> subjectId = const Value.absent(),
                Value<SessionBlockTag> blockTag = const Value.absent(),
                Value<int?> focusRating = const Value.absent(),
                Value<bool> dnd = const Value.absent(),
                Value<int> pomodoros = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimeSessionsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                habitId: habitId,
                dateKey: dateKey,
                startAt: startAt,
                endAt: endAt,
                breakMinutes: breakMinutes,
                netSeconds: netSeconds,
                subjectId: subjectId,
                blockTag: blockTag,
                focusRating: focusRating,
                dnd: dnd,
                pomodoros: pomodoros,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TimeSessionsTable, TimeSessionRow>(table),
                  $$TimeSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({habitId = false, subjectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (habitId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.habitId,
                        referencedTable: $$TimeSessionsTableReferences
                            ._habitIdTable(db),
                        referencedColumn: $$TimeSessionsTableReferences
                            ._habitIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (subjectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.subjectId,
                        referencedTable: $$TimeSessionsTableReferences
                            ._subjectIdTable(db),
                        referencedColumn: $$TimeSessionsTableReferences
                            ._subjectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TimeSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TimeSessionsTable,
      TimeSessionRow,
      $$TimeSessionsTableFilterComposer,
      $$TimeSessionsTableOrderingComposer,
      $$TimeSessionsTableAnnotationComposer,
      $$TimeSessionsTableCreateCompanionBuilder,
      $$TimeSessionsTableUpdateCompanionBuilder,
      (TimeSessionRow, $$TimeSessionsTableReferences),
      TimeSessionRow,
      PrefetchHooks Function({bool habitId, bool subjectId})
    >;
typedef $$TestAttemptsTableCreateCompanionBuilder =
    TestAttemptsCompanion Function({
      required String id,
      required int updatedAt,
      Value<int?> deletedAt,
      required String deviceId,
      Value<bool> isDirty,
      required String dateKey,
      required String platformName,
      required String examTier,
      Value<String> sectionsJson,
      Value<double> total,
      Value<double> maxScore,
      Value<double> scorePercent,
      Value<double> accuracyPercent,
      Value<double?> percentile,
      Value<String?> topLeak,
      Value<List<String>> actionItemsJson,
      Value<int> rowid,
    });
typedef $$TestAttemptsTableUpdateCompanionBuilder =
    TestAttemptsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int?> deletedAt,
      Value<String> deviceId,
      Value<bool> isDirty,
      Value<String> dateKey,
      Value<String> platformName,
      Value<String> examTier,
      Value<String> sectionsJson,
      Value<double> total,
      Value<double> maxScore,
      Value<double> scorePercent,
      Value<double> accuracyPercent,
      Value<double?> percentile,
      Value<String?> topLeak,
      Value<List<String>> actionItemsJson,
      Value<int> rowid,
    });

final class $$TestAttemptsTableReferences
    extends BaseReferences<_$AppDatabase, $TestAttemptsTable, TestAttemptRow> {
  $$TestAttemptsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ErrorNotesTable, List<ErrorNoteRow>>
  _errorNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.errorNotes,
    aliasName: 'test_attempts__id__error_notes__test_id',
  );

  $$ErrorNotesTableProcessedTableManager get errorNotesRefs {
    final manager = $$ErrorNotesTableTableManager(
      $_db,
      $_db.errorNotes,
    ).filter((f) => f.testId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_errorNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TestAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $TestAttemptsTable> {
  $$TestAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platformName => $composableBuilder(
    column: $table.platformName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get examTier => $composableBuilder(
    column: $table.examTier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sectionsJson => $composableBuilder(
    column: $table.sectionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxScore => $composableBuilder(
    column: $table.maxScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get scorePercent => $composableBuilder(
    column: $table.scorePercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracyPercent => $composableBuilder(
    column: $table.accuracyPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get percentile => $composableBuilder(
    column: $table.percentile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topLeak => $composableBuilder(
    column: $table.topLeak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get actionItemsJson => $composableBuilder(
    column: $table.actionItemsJson,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  Expression<bool> errorNotesRefs(
    Expression<bool> Function($$ErrorNotesTableFilterComposer f) f,
  ) {
    final $$ErrorNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.errorNotes,
      getReferencedColumn: (t) => t.testId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ErrorNotesTableFilterComposer(
            $db: $db,
            $table: $db.errorNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TestAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $TestAttemptsTable> {
  $$TestAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platformName => $composableBuilder(
    column: $table.platformName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get examTier => $composableBuilder(
    column: $table.examTier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sectionsJson => $composableBuilder(
    column: $table.sectionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxScore => $composableBuilder(
    column: $table.maxScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get scorePercent => $composableBuilder(
    column: $table.scorePercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracyPercent => $composableBuilder(
    column: $table.accuracyPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get percentile => $composableBuilder(
    column: $table.percentile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topLeak => $composableBuilder(
    column: $table.topLeak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actionItemsJson => $composableBuilder(
    column: $table.actionItemsJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TestAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TestAttemptsTable> {
  $$TestAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get platformName => $composableBuilder(
    column: $table.platformName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get examTier =>
      $composableBuilder(column: $table.examTier, builder: (column) => column);

  GeneratedColumn<String> get sectionsJson => $composableBuilder(
    column: $table.sectionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<double> get maxScore =>
      $composableBuilder(column: $table.maxScore, builder: (column) => column);

  GeneratedColumn<double> get scorePercent => $composableBuilder(
    column: $table.scorePercent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get accuracyPercent => $composableBuilder(
    column: $table.accuracyPercent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get percentile => $composableBuilder(
    column: $table.percentile,
    builder: (column) => column,
  );

  GeneratedColumn<String> get topLeak =>
      $composableBuilder(column: $table.topLeak, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get actionItemsJson =>
      $composableBuilder(
        column: $table.actionItemsJson,
        builder: (column) => column,
      );

  Expression<T> errorNotesRefs<T extends Object>(
    Expression<T> Function($$ErrorNotesTableAnnotationComposer a) f,
  ) {
    final $$ErrorNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.errorNotes,
      getReferencedColumn: (t) => t.testId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ErrorNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.errorNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TestAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TestAttemptsTable,
          TestAttemptRow,
          $$TestAttemptsTableFilterComposer,
          $$TestAttemptsTableOrderingComposer,
          $$TestAttemptsTableAnnotationComposer,
          $$TestAttemptsTableCreateCompanionBuilder,
          $$TestAttemptsTableUpdateCompanionBuilder,
          (TestAttemptRow, $$TestAttemptsTableReferences),
          TestAttemptRow,
          PrefetchHooks Function({bool errorNotesRefs})
        > {
  $$TestAttemptsTableTableManager(_$AppDatabase db, $TestAttemptsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TestAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TestAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TestAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> dateKey = const Value.absent(),
                Value<String> platformName = const Value.absent(),
                Value<String> examTier = const Value.absent(),
                Value<String> sectionsJson = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<double> maxScore = const Value.absent(),
                Value<double> scorePercent = const Value.absent(),
                Value<double> accuracyPercent = const Value.absent(),
                Value<double?> percentile = const Value.absent(),
                Value<String?> topLeak = const Value.absent(),
                Value<List<String>> actionItemsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TestAttemptsCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                dateKey: dateKey,
                platformName: platformName,
                examTier: examTier,
                sectionsJson: sectionsJson,
                total: total,
                maxScore: maxScore,
                scorePercent: scorePercent,
                accuracyPercent: accuracyPercent,
                percentile: percentile,
                topLeak: topLeak,
                actionItemsJson: actionItemsJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String dateKey,
                required String platformName,
                required String examTier,
                Value<String> sectionsJson = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<double> maxScore = const Value.absent(),
                Value<double> scorePercent = const Value.absent(),
                Value<double> accuracyPercent = const Value.absent(),
                Value<double?> percentile = const Value.absent(),
                Value<String?> topLeak = const Value.absent(),
                Value<List<String>> actionItemsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TestAttemptsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                dateKey: dateKey,
                platformName: platformName,
                examTier: examTier,
                sectionsJson: sectionsJson,
                total: total,
                maxScore: maxScore,
                scorePercent: scorePercent,
                accuracyPercent: accuracyPercent,
                percentile: percentile,
                topLeak: topLeak,
                actionItemsJson: actionItemsJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TestAttemptsTable, TestAttemptRow>(table),
                  $$TestAttemptsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({errorNotesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (errorNotesRefs) db.errorNotes],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (errorNotesRefs)
                    await $_getPrefetchedDataByColumns<
                      TestAttemptRow,
                      $TestAttemptsTable,
                      ErrorNoteRow,
                      $ErrorNotesTable
                    >(
                      currentTable: table,
                      referencedTable: $$TestAttemptsTableReferences
                          ._errorNotesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TestAttemptsTableReferences(
                            db,
                            table,
                            p0,
                          ).errorNotesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'test_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TestAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TestAttemptsTable,
      TestAttemptRow,
      $$TestAttemptsTableFilterComposer,
      $$TestAttemptsTableOrderingComposer,
      $$TestAttemptsTableAnnotationComposer,
      $$TestAttemptsTableCreateCompanionBuilder,
      $$TestAttemptsTableUpdateCompanionBuilder,
      (TestAttemptRow, $$TestAttemptsTableReferences),
      TestAttemptRow,
      PrefetchHooks Function({bool errorNotesRefs})
    >;
typedef $$ErrorNotesTableCreateCompanionBuilder = ErrorNotesCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  Value<String?> testId,
  required String subjectId,
  required String topic,
  Value<MistakeType> mistakeType,
  required String note,
  Value<bool> resolved,
  Value<String?> revisitOn,
  Value<int> rowid,
});
typedef $$ErrorNotesTableUpdateCompanionBuilder = ErrorNotesCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<String?> testId,
  Value<String> subjectId,
  Value<String> topic,
  Value<MistakeType> mistakeType,
  Value<String> note,
  Value<bool> resolved,
  Value<String?> revisitOn,
  Value<int> rowid,
});

final class $$ErrorNotesTableReferences
    extends BaseReferences<_$AppDatabase, $ErrorNotesTable, ErrorNoteRow> {
  $$ErrorNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TestAttemptsTable _testIdTable(_$AppDatabase db) =>
      db.testAttempts.createAlias('error_notes__test_id__test_attempts__id');

  $$TestAttemptsTableProcessedTableManager? get testId {
    final $_column = $_itemColumn<String>('test_id');
    if ($_column == null) return null;
    final manager = $$TestAttemptsTableTableManager(
      $_db,
      $_db.testAttempts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_testIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SubjectsTable _subjectIdTable(_$AppDatabase db) =>
      db.subjects.createAlias('error_notes__subject_id__subjects__id');

  $$SubjectsTableProcessedTableManager get subjectId {
    final $_column = $_itemColumn<String>('subject_id')!;

    final manager = $$SubjectsTableTableManager(
      $_db,
      $_db.subjects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subjectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ErrorNotesTableFilterComposer
    extends Composer<_$AppDatabase, $ErrorNotesTable> {
  $$ErrorNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MistakeType, MistakeType, String>
  get mistakeType => $composableBuilder(
    column: $table.mistakeType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get resolved => $composableBuilder(
    column: $table.resolved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get revisitOn => $composableBuilder(
    column: $table.revisitOn,
    builder: (column) => ColumnFilters(column),
  );

  $$TestAttemptsTableFilterComposer get testId {
    final $$TestAttemptsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.testId,
      referencedTable: $db.testAttempts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TestAttemptsTableFilterComposer(
            $db: $db,
            $table: $db.testAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SubjectsTableFilterComposer get subjectId {
    final $$SubjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subjectId,
      referencedTable: $db.subjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubjectsTableFilterComposer(
            $db: $db,
            $table: $db.subjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ErrorNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $ErrorNotesTable> {
  $$ErrorNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mistakeType => $composableBuilder(
    column: $table.mistakeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get resolved => $composableBuilder(
    column: $table.resolved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get revisitOn => $composableBuilder(
    column: $table.revisitOn,
    builder: (column) => ColumnOrderings(column),
  );

  $$TestAttemptsTableOrderingComposer get testId {
    final $$TestAttemptsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.testId,
      referencedTable: $db.testAttempts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TestAttemptsTableOrderingComposer(
            $db: $db,
            $table: $db.testAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SubjectsTableOrderingComposer get subjectId {
    final $$SubjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subjectId,
      referencedTable: $db.subjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubjectsTableOrderingComposer(
            $db: $db,
            $table: $db.subjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ErrorNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ErrorNotesTable> {
  $$ErrorNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get topic =>
      $composableBuilder(column: $table.topic, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MistakeType, String> get mistakeType =>
      $composableBuilder(
        column: $table.mistakeType,
        builder: (column) => column,
      );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get resolved =>
      $composableBuilder(column: $table.resolved, builder: (column) => column);

  GeneratedColumn<String> get revisitOn =>
      $composableBuilder(column: $table.revisitOn, builder: (column) => column);

  $$TestAttemptsTableAnnotationComposer get testId {
    final $$TestAttemptsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.testId,
      referencedTable: $db.testAttempts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TestAttemptsTableAnnotationComposer(
            $db: $db,
            $table: $db.testAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SubjectsTableAnnotationComposer get subjectId {
    final $$SubjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subjectId,
      referencedTable: $db.subjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.subjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ErrorNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ErrorNotesTable,
          ErrorNoteRow,
          $$ErrorNotesTableFilterComposer,
          $$ErrorNotesTableOrderingComposer,
          $$ErrorNotesTableAnnotationComposer,
          $$ErrorNotesTableCreateCompanionBuilder,
          $$ErrorNotesTableUpdateCompanionBuilder,
          (ErrorNoteRow, $$ErrorNotesTableReferences),
          ErrorNoteRow,
          PrefetchHooks Function({bool testId, bool subjectId})
        > {
  $$ErrorNotesTableTableManager(_$AppDatabase db, $ErrorNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ErrorNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ErrorNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ErrorNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String?> testId = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<String> topic = const Value.absent(),
                Value<MistakeType> mistakeType = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<bool> resolved = const Value.absent(),
                Value<String?> revisitOn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ErrorNotesCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                testId: testId,
                subjectId: subjectId,
                topic: topic,
                mistakeType: mistakeType,
                note: note,
                resolved: resolved,
                revisitOn: revisitOn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                Value<String?> testId = const Value.absent(),
                required String subjectId,
                required String topic,
                Value<MistakeType> mistakeType = const Value.absent(),
                required String note,
                Value<bool> resolved = const Value.absent(),
                Value<String?> revisitOn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ErrorNotesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                testId: testId,
                subjectId: subjectId,
                topic: topic,
                mistakeType: mistakeType,
                note: note,
                resolved: resolved,
                revisitOn: revisitOn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ErrorNotesTable, ErrorNoteRow>(table),
                  $$ErrorNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({testId = false, subjectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (testId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.testId,
                        referencedTable: $$ErrorNotesTableReferences
                            ._testIdTable(db),
                        referencedColumn: $$ErrorNotesTableReferences
                            ._testIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (subjectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.subjectId,
                        referencedTable: $$ErrorNotesTableReferences
                            ._subjectIdTable(db),
                        referencedColumn: $$ErrorNotesTableReferences
                            ._subjectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ErrorNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ErrorNotesTable,
      ErrorNoteRow,
      $$ErrorNotesTableFilterComposer,
      $$ErrorNotesTableOrderingComposer,
      $$ErrorNotesTableAnnotationComposer,
      $$ErrorNotesTableCreateCompanionBuilder,
      $$ErrorNotesTableUpdateCompanionBuilder,
      (ErrorNoteRow, $$ErrorNotesTableReferences),
      ErrorNoteRow,
      PrefetchHooks Function({bool testId, bool subjectId})
    >;
typedef $$ExercisesTableCreateCompanionBuilder = ExercisesCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  required String name,
  Value<double> startKg,
  Value<double> goal1Rm,
  Value<double> sortOrder,
  Value<int> rowid,
});
typedef $$ExercisesTableUpdateCompanionBuilder = ExercisesCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<String> name,
  Value<double> startKg,
  Value<double> goal1Rm,
  Value<double> sortOrder,
  Value<int> rowid,
});

final class $$ExercisesTableReferences
    extends BaseReferences<_$AppDatabase, $ExercisesTable, ExerciseRow> {
  $$ExercisesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SetEntriesTable, List<SetEntryRow>>
  _setEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.setEntries,
    aliasName: 'exercises__id__set_entries__exercise_id',
  );

  $$SetEntriesTableProcessedTableManager get setEntriesRefs {
    final manager = $$SetEntriesTableTableManager(
      $_db,
      $_db.setEntries,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_setEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get startKg => $composableBuilder(
    column: $table.startKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get goal1Rm => $composableBuilder(
    column: $table.goal1Rm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> setEntriesRefs(
    Expression<bool> Function($$SetEntriesTableFilterComposer f) f,
  ) {
    final $$SetEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setEntries,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetEntriesTableFilterComposer(
            $db: $db,
            $table: $db.setEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get startKg => $composableBuilder(
    column: $table.startKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get goal1Rm => $composableBuilder(
    column: $table.goal1Rm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get startKg =>
      $composableBuilder(column: $table.startKg, builder: (column) => column);

  GeneratedColumn<double> get goal1Rm =>
      $composableBuilder(column: $table.goal1Rm, builder: (column) => column);

  GeneratedColumn<double> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> setEntriesRefs<T extends Object>(
    Expression<T> Function($$SetEntriesTableAnnotationComposer a) f,
  ) {
    final $$SetEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setEntries,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.setEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExercisesTable,
          ExerciseRow,
          $$ExercisesTableFilterComposer,
          $$ExercisesTableOrderingComposer,
          $$ExercisesTableAnnotationComposer,
          $$ExercisesTableCreateCompanionBuilder,
          $$ExercisesTableUpdateCompanionBuilder,
          (ExerciseRow, $$ExercisesTableReferences),
          ExerciseRow,
          PrefetchHooks Function({bool setEntriesRefs})
        > {
  $$ExercisesTableTableManager(_$AppDatabase db, $ExercisesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> startKg = const Value.absent(),
                Value<double> goal1Rm = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                name: name,
                startKg: startKg,
                goal1Rm: goal1Rm,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String name,
                Value<double> startKg = const Value.absent(),
                Value<double> goal1Rm = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                name: name,
                startKg: startKg,
                goal1Rm: goal1Rm,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExercisesTable, ExerciseRow>(table),
                  $$ExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({setEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (setEntriesRefs) db.setEntries],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (setEntriesRefs)
                    await $_getPrefetchedDataByColumns<
                      ExerciseRow,
                      $ExercisesTable,
                      SetEntryRow,
                      $SetEntriesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ExercisesTableReferences
                          ._setEntriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ExercisesTableReferences(
                            db,
                            table,
                            p0,
                          ).setEntriesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'exercise_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExercisesTable,
      ExerciseRow,
      $$ExercisesTableFilterComposer,
      $$ExercisesTableOrderingComposer,
      $$ExercisesTableAnnotationComposer,
      $$ExercisesTableCreateCompanionBuilder,
      $$ExercisesTableUpdateCompanionBuilder,
      (ExerciseRow, $$ExercisesTableReferences),
      ExerciseRow,
      PrefetchHooks Function({bool setEntriesRefs})
    >;
typedef $$WorkoutSessionsTableCreateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      required String id,
      required int updatedAt,
      Value<int?> deletedAt,
      required String deviceId,
      Value<bool> isDirty,
      required String dateKey,
      required String splitKey,
      Value<int> durationMinutes,
      Value<int?> energy,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$WorkoutSessionsTableUpdateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int?> deletedAt,
      Value<String> deviceId,
      Value<bool> isDirty,
      Value<String> dateKey,
      Value<String> splitKey,
      Value<int> durationMinutes,
      Value<int?> energy,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $$WorkoutSessionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $WorkoutSessionsTable,
          WorkoutSessionRow
        > {
  $$WorkoutSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SetEntriesTable, List<SetEntryRow>>
  _setEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.setEntries,
    aliasName: 'workout_sessions__id__set_entries__workout_session_id',
  );

  $$SetEntriesTableProcessedTableManager get setEntriesRefs {
    final manager = $$SetEntriesTableTableManager($_db, $_db.setEntries).filter(
      (f) => f.workoutSessionId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_setEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorkoutSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get splitKey => $composableBuilder(
    column: $table.splitKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get energy => $composableBuilder(
    column: $table.energy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> setEntriesRefs(
    Expression<bool> Function($$SetEntriesTableFilterComposer f) f,
  ) {
    final $$SetEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setEntries,
      getReferencedColumn: (t) => t.workoutSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetEntriesTableFilterComposer(
            $db: $db,
            $table: $db.setEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get splitKey => $composableBuilder(
    column: $table.splitKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get energy => $composableBuilder(
    column: $table.energy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get splitKey =>
      $composableBuilder(column: $table.splitKey, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get energy =>
      $composableBuilder(column: $table.energy, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> setEntriesRefs<T extends Object>(
    Expression<T> Function($$SetEntriesTableAnnotationComposer a) f,
  ) {
    final $$SetEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.setEntries,
      getReferencedColumn: (t) => t.workoutSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SetEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.setEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutSessionsTable,
          WorkoutSessionRow,
          $$WorkoutSessionsTableFilterComposer,
          $$WorkoutSessionsTableOrderingComposer,
          $$WorkoutSessionsTableAnnotationComposer,
          $$WorkoutSessionsTableCreateCompanionBuilder,
          $$WorkoutSessionsTableUpdateCompanionBuilder,
          (WorkoutSessionRow, $$WorkoutSessionsTableReferences),
          WorkoutSessionRow,
          PrefetchHooks Function({bool setEntriesRefs})
        > {
  $$WorkoutSessionsTableTableManager(
    _$AppDatabase db,
    $WorkoutSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> dateKey = const Value.absent(),
                Value<String> splitKey = const Value.absent(),
                Value<int> durationMinutes = const Value.absent(),
                Value<int?> energy = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSessionsCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                dateKey: dateKey,
                splitKey: splitKey,
                durationMinutes: durationMinutes,
                energy: energy,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String dateKey,
                required String splitKey,
                Value<int> durationMinutes = const Value.absent(),
                Value<int?> energy = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSessionsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                dateKey: dateKey,
                splitKey: splitKey,
                durationMinutes: durationMinutes,
                energy: energy,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkoutSessionsTable, WorkoutSessionRow>(table),
                  $$WorkoutSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({setEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (setEntriesRefs) db.setEntries],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (setEntriesRefs)
                    await $_getPrefetchedDataByColumns<
                      WorkoutSessionRow,
                      $WorkoutSessionsTable,
                      SetEntryRow,
                      $SetEntriesTable
                    >(
                      currentTable: table,
                      referencedTable: $$WorkoutSessionsTableReferences
                          ._setEntriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$WorkoutSessionsTableReferences(
                            db,
                            table,
                            p0,
                          ).setEntriesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'workout_session_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$WorkoutSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutSessionsTable,
      WorkoutSessionRow,
      $$WorkoutSessionsTableFilterComposer,
      $$WorkoutSessionsTableOrderingComposer,
      $$WorkoutSessionsTableAnnotationComposer,
      $$WorkoutSessionsTableCreateCompanionBuilder,
      $$WorkoutSessionsTableUpdateCompanionBuilder,
      (WorkoutSessionRow, $$WorkoutSessionsTableReferences),
      WorkoutSessionRow,
      PrefetchHooks Function({bool setEntriesRefs})
    >;
typedef $$SetEntriesTableCreateCompanionBuilder = SetEntriesCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  required String workoutSessionId,
  required String exerciseId,
  required double weightKg,
  required int reps,
  Value<double?> rpe,
  Value<double> sortOrder,
  Value<int> rowid,
});
typedef $$SetEntriesTableUpdateCompanionBuilder = SetEntriesCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<String> workoutSessionId,
  Value<String> exerciseId,
  Value<double> weightKg,
  Value<int> reps,
  Value<double?> rpe,
  Value<double> sortOrder,
  Value<int> rowid,
});

final class $$SetEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $SetEntriesTable, SetEntryRow> {
  $$SetEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkoutSessionsTable _workoutSessionIdTable(_$AppDatabase db) => db
      .workoutSessions
      .createAlias('set_entries__workout_session_id__workout_sessions__id');

  $$WorkoutSessionsTableProcessedTableManager get workoutSessionId {
    final $_column = $_itemColumn<String>('workout_session_id')!;

    final manager = $$WorkoutSessionsTableTableManager(
      $_db,
      $_db.workoutSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutSessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias('set_entries__exercise_id__exercises__id');

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SetEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SetEntriesTable> {
  $$SetEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rpe => $composableBuilder(
    column: $table.rpe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$WorkoutSessionsTableFilterComposer get workoutSessionId {
    final $$WorkoutSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutSessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSessionsTableFilterComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SetEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SetEntriesTable> {
  $$SetEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rpe => $composableBuilder(
    column: $table.rpe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$WorkoutSessionsTableOrderingComposer get workoutSessionId {
    final $$WorkoutSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutSessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SetEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SetEntriesTable> {
  $$SetEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<double> get rpe =>
      $composableBuilder(column: $table.rpe, builder: (column) => column);

  GeneratedColumn<double> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$WorkoutSessionsTableAnnotationComposer get workoutSessionId {
    final $$WorkoutSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutSessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SetEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SetEntriesTable,
          SetEntryRow,
          $$SetEntriesTableFilterComposer,
          $$SetEntriesTableOrderingComposer,
          $$SetEntriesTableAnnotationComposer,
          $$SetEntriesTableCreateCompanionBuilder,
          $$SetEntriesTableUpdateCompanionBuilder,
          (SetEntryRow, $$SetEntriesTableReferences),
          SetEntryRow,
          PrefetchHooks Function({bool workoutSessionId, bool exerciseId})
        > {
  $$SetEntriesTableTableManager(_$AppDatabase db, $SetEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SetEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SetEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SetEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> workoutSessionId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<double> weightKg = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<double?> rpe = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetEntriesCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                workoutSessionId: workoutSessionId,
                exerciseId: exerciseId,
                weightKg: weightKg,
                reps: reps,
                rpe: rpe,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String workoutSessionId,
                required String exerciseId,
                required double weightKg,
                required int reps,
                Value<double?> rpe = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetEntriesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                workoutSessionId: workoutSessionId,
                exerciseId: exerciseId,
                weightKg: weightKg,
                reps: reps,
                rpe: rpe,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SetEntriesTable, SetEntryRow>(table),
                  $$SetEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({workoutSessionId = false, exerciseId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (workoutSessionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.workoutSessionId,
                            referencedTable: $$SetEntriesTableReferences
                                ._workoutSessionIdTable(db),
                            referencedColumn: $$SetEntriesTableReferences
                                ._workoutSessionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (exerciseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.exerciseId,
                            referencedTable: $$SetEntriesTableReferences
                                ._exerciseIdTable(db),
                            referencedColumn: $$SetEntriesTableReferences
                                ._exerciseIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$SetEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SetEntriesTable,
      SetEntryRow,
      $$SetEntriesTableFilterComposer,
      $$SetEntriesTableOrderingComposer,
      $$SetEntriesTableAnnotationComposer,
      $$SetEntriesTableCreateCompanionBuilder,
      $$SetEntriesTableUpdateCompanionBuilder,
      (SetEntryRow, $$SetEntriesTableReferences),
      SetEntryRow,
      PrefetchHooks Function({bool workoutSessionId, bool exerciseId})
    >;
typedef $$ExamGoalsTableCreateCompanionBuilder = ExamGoalsCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  required String examName,
  required String examDate,
  Value<double> dailyStudyHoursGoal,
  Value<double> nightStudyHoursGoal,
  Value<int> rowid,
});
typedef $$ExamGoalsTableUpdateCompanionBuilder = ExamGoalsCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<String> examName,
  Value<String> examDate,
  Value<double> dailyStudyHoursGoal,
  Value<double> nightStudyHoursGoal,
  Value<int> rowid,
});

final class $$ExamGoalsTableReferences
    extends BaseReferences<_$AppDatabase, $ExamGoalsTable, ExamGoalRow> {
  $$ExamGoalsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ExamPhasesTable, List<ExamPhaseRow>>
  _examPhasesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.examPhases,
    aliasName: 'exam_goals__id__exam_phases__exam_goal_id',
  );

  $$ExamPhasesTableProcessedTableManager get examPhasesRefs {
    final manager = $$ExamPhasesTableTableManager(
      $_db,
      $_db.examPhases,
    ).filter((f) => f.examGoalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_examPhasesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExamGoalsTableFilterComposer
    extends Composer<_$AppDatabase, $ExamGoalsTable> {
  $$ExamGoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get examName => $composableBuilder(
    column: $table.examName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get examDate => $composableBuilder(
    column: $table.examDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dailyStudyHoursGoal => $composableBuilder(
    column: $table.dailyStudyHoursGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nightStudyHoursGoal => $composableBuilder(
    column: $table.nightStudyHoursGoal,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> examPhasesRefs(
    Expression<bool> Function($$ExamPhasesTableFilterComposer f) f,
  ) {
    final $$ExamPhasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examPhases,
      getReferencedColumn: (t) => t.examGoalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamPhasesTableFilterComposer(
            $db: $db,
            $table: $db.examPhases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExamGoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExamGoalsTable> {
  $$ExamGoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get examName => $composableBuilder(
    column: $table.examName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get examDate => $composableBuilder(
    column: $table.examDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dailyStudyHoursGoal => $composableBuilder(
    column: $table.dailyStudyHoursGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nightStudyHoursGoal => $composableBuilder(
    column: $table.nightStudyHoursGoal,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExamGoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExamGoalsTable> {
  $$ExamGoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get examName =>
      $composableBuilder(column: $table.examName, builder: (column) => column);

  GeneratedColumn<String> get examDate =>
      $composableBuilder(column: $table.examDate, builder: (column) => column);

  GeneratedColumn<double> get dailyStudyHoursGoal => $composableBuilder(
    column: $table.dailyStudyHoursGoal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get nightStudyHoursGoal => $composableBuilder(
    column: $table.nightStudyHoursGoal,
    builder: (column) => column,
  );

  Expression<T> examPhasesRefs<T extends Object>(
    Expression<T> Function($$ExamPhasesTableAnnotationComposer a) f,
  ) {
    final $$ExamPhasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.examPhases,
      getReferencedColumn: (t) => t.examGoalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamPhasesTableAnnotationComposer(
            $db: $db,
            $table: $db.examPhases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExamGoalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExamGoalsTable,
          ExamGoalRow,
          $$ExamGoalsTableFilterComposer,
          $$ExamGoalsTableOrderingComposer,
          $$ExamGoalsTableAnnotationComposer,
          $$ExamGoalsTableCreateCompanionBuilder,
          $$ExamGoalsTableUpdateCompanionBuilder,
          (ExamGoalRow, $$ExamGoalsTableReferences),
          ExamGoalRow,
          PrefetchHooks Function({bool examPhasesRefs})
        > {
  $$ExamGoalsTableTableManager(_$AppDatabase db, $ExamGoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExamGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExamGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExamGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> examName = const Value.absent(),
                Value<String> examDate = const Value.absent(),
                Value<double> dailyStudyHoursGoal = const Value.absent(),
                Value<double> nightStudyHoursGoal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExamGoalsCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                examName: examName,
                examDate: examDate,
                dailyStudyHoursGoal: dailyStudyHoursGoal,
                nightStudyHoursGoal: nightStudyHoursGoal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String examName,
                required String examDate,
                Value<double> dailyStudyHoursGoal = const Value.absent(),
                Value<double> nightStudyHoursGoal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExamGoalsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                examName: examName,
                examDate: examDate,
                dailyStudyHoursGoal: dailyStudyHoursGoal,
                nightStudyHoursGoal: nightStudyHoursGoal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExamGoalsTable, ExamGoalRow>(table),
                  $$ExamGoalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({examPhasesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (examPhasesRefs) db.examPhases],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (examPhasesRefs)
                    await $_getPrefetchedDataByColumns<
                      ExamGoalRow,
                      $ExamGoalsTable,
                      ExamPhaseRow,
                      $ExamPhasesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ExamGoalsTableReferences
                          ._examPhasesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ExamGoalsTableReferences(
                            db,
                            table,
                            p0,
                          ).examPhasesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'exam_goal_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ExamGoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExamGoalsTable,
      ExamGoalRow,
      $$ExamGoalsTableFilterComposer,
      $$ExamGoalsTableOrderingComposer,
      $$ExamGoalsTableAnnotationComposer,
      $$ExamGoalsTableCreateCompanionBuilder,
      $$ExamGoalsTableUpdateCompanionBuilder,
      (ExamGoalRow, $$ExamGoalsTableReferences),
      ExamGoalRow,
      PrefetchHooks Function({bool examPhasesRefs})
    >;
typedef $$ExamPhasesTableCreateCompanionBuilder = ExamPhasesCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  required String examGoalId,
  required String name,
  required String startDate,
  required String endDate,
  Value<String?> targetPresetJson,
  Value<int> rowid,
});
typedef $$ExamPhasesTableUpdateCompanionBuilder = ExamPhasesCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<String> examGoalId,
  Value<String> name,
  Value<String> startDate,
  Value<String> endDate,
  Value<String?> targetPresetJson,
  Value<int> rowid,
});

final class $$ExamPhasesTableReferences
    extends BaseReferences<_$AppDatabase, $ExamPhasesTable, ExamPhaseRow> {
  $$ExamPhasesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExamGoalsTable _examGoalIdTable(_$AppDatabase db) =>
      db.examGoals.createAlias('exam_phases__exam_goal_id__exam_goals__id');

  $$ExamGoalsTableProcessedTableManager get examGoalId {
    final $_column = $_itemColumn<String>('exam_goal_id')!;

    final manager = $$ExamGoalsTableTableManager(
      $_db,
      $_db.examGoals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_examGoalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExamPhasesTableFilterComposer
    extends Composer<_$AppDatabase, $ExamPhasesTable> {
  $$ExamPhasesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetPresetJson => $composableBuilder(
    column: $table.targetPresetJson,
    builder: (column) => ColumnFilters(column),
  );

  $$ExamGoalsTableFilterComposer get examGoalId {
    final $$ExamGoalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examGoalId,
      referencedTable: $db.examGoals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamGoalsTableFilterComposer(
            $db: $db,
            $table: $db.examGoals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamPhasesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExamPhasesTable> {
  $$ExamPhasesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetPresetJson => $composableBuilder(
    column: $table.targetPresetJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExamGoalsTableOrderingComposer get examGoalId {
    final $$ExamGoalsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examGoalId,
      referencedTable: $db.examGoals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamGoalsTableOrderingComposer(
            $db: $db,
            $table: $db.examGoals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamPhasesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExamPhasesTable> {
  $$ExamPhasesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get targetPresetJson => $composableBuilder(
    column: $table.targetPresetJson,
    builder: (column) => column,
  );

  $$ExamGoalsTableAnnotationComposer get examGoalId {
    final $$ExamGoalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.examGoalId,
      referencedTable: $db.examGoals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExamGoalsTableAnnotationComposer(
            $db: $db,
            $table: $db.examGoals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExamPhasesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExamPhasesTable,
          ExamPhaseRow,
          $$ExamPhasesTableFilterComposer,
          $$ExamPhasesTableOrderingComposer,
          $$ExamPhasesTableAnnotationComposer,
          $$ExamPhasesTableCreateCompanionBuilder,
          $$ExamPhasesTableUpdateCompanionBuilder,
          (ExamPhaseRow, $$ExamPhasesTableReferences),
          ExamPhaseRow,
          PrefetchHooks Function({bool examGoalId})
        > {
  $$ExamPhasesTableTableManager(_$AppDatabase db, $ExamPhasesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExamPhasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExamPhasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExamPhasesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> examGoalId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> endDate = const Value.absent(),
                Value<String?> targetPresetJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExamPhasesCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                examGoalId: examGoalId,
                name: name,
                startDate: startDate,
                endDate: endDate,
                targetPresetJson: targetPresetJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String examGoalId,
                required String name,
                required String startDate,
                required String endDate,
                Value<String?> targetPresetJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExamPhasesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                examGoalId: examGoalId,
                name: name,
                startDate: startDate,
                endDate: endDate,
                targetPresetJson: targetPresetJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExamPhasesTable, ExamPhaseRow>(table),
                  $$ExamPhasesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({examGoalId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (examGoalId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.examGoalId,
                        referencedTable: $$ExamPhasesTableReferences
                            ._examGoalIdTable(db),
                        referencedColumn: $$ExamPhasesTableReferences
                            ._examGoalIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ExamPhasesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExamPhasesTable,
      ExamPhaseRow,
      $$ExamPhasesTableFilterComposer,
      $$ExamPhasesTableOrderingComposer,
      $$ExamPhasesTableAnnotationComposer,
      $$ExamPhasesTableCreateCompanionBuilder,
      $$ExamPhasesTableUpdateCompanionBuilder,
      (ExamPhaseRow, $$ExamPhasesTableReferences),
      ExamPhaseRow,
      PrefetchHooks Function({bool examGoalId})
    >;
typedef $$TimeBlocksTableCreateCompanionBuilder = TimeBlocksCompanion Function({
  required String id,
  required int updatedAt,
  Value<int?> deletedAt,
  required String deviceId,
  Value<bool> isDirty,
  required int startMinutes,
  required int endMinutes,
  required String title,
  Value<String?> ruleText,
  Value<String?> linkedHabitId,
  Value<int> daysMask,
  Value<double> sortOrder,
  Value<int> rowid,
});
typedef $$TimeBlocksTableUpdateCompanionBuilder = TimeBlocksCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int?> deletedAt,
  Value<String> deviceId,
  Value<bool> isDirty,
  Value<int> startMinutes,
  Value<int> endMinutes,
  Value<String> title,
  Value<String?> ruleText,
  Value<String?> linkedHabitId,
  Value<int> daysMask,
  Value<double> sortOrder,
  Value<int> rowid,
});

final class $$TimeBlocksTableReferences
    extends BaseReferences<_$AppDatabase, $TimeBlocksTable, TimeBlockRow> {
  $$TimeBlocksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $HabitsTable _linkedHabitIdTable(_$AppDatabase db) =>
      db.habits.createAlias('time_blocks__linked_habit_id__habits__id');

  $$HabitsTableProcessedTableManager? get linkedHabitId {
    final $_column = $_itemColumn<String>('linked_habit_id');
    if ($_column == null) return null;
    final manager = $$HabitsTableTableManager(
      $_db,
      $_db.habits,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_linkedHabitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TimeBlocksTableFilterComposer
    extends Composer<_$AppDatabase, $TimeBlocksTable> {
  $$TimeBlocksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruleText => $composableBuilder(
    column: $table.ruleText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysMask => $composableBuilder(
    column: $table.daysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$HabitsTableFilterComposer get linkedHabitId {
    final $$HabitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedHabitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableFilterComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimeBlocksTableOrderingComposer
    extends Composer<_$AppDatabase, $TimeBlocksTable> {
  $$TimeBlocksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruleText => $composableBuilder(
    column: $table.ruleText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysMask => $composableBuilder(
    column: $table.daysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$HabitsTableOrderingComposer get linkedHabitId {
    final $$HabitsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedHabitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableOrderingComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimeBlocksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TimeBlocksTable> {
  $$TimeBlocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endMinutes => $composableBuilder(
    column: $table.endMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get ruleText =>
      $composableBuilder(column: $table.ruleText, builder: (column) => column);

  GeneratedColumn<int> get daysMask =>
      $composableBuilder(column: $table.daysMask, builder: (column) => column);

  GeneratedColumn<double> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$HabitsTableAnnotationComposer get linkedHabitId {
    final $$HabitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedHabitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableAnnotationComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimeBlocksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TimeBlocksTable,
          TimeBlockRow,
          $$TimeBlocksTableFilterComposer,
          $$TimeBlocksTableOrderingComposer,
          $$TimeBlocksTableAnnotationComposer,
          $$TimeBlocksTableCreateCompanionBuilder,
          $$TimeBlocksTableUpdateCompanionBuilder,
          (TimeBlockRow, $$TimeBlocksTableReferences),
          TimeBlockRow,
          PrefetchHooks Function({bool linkedHabitId})
        > {
  $$TimeBlocksTableTableManager(_$AppDatabase db, $TimeBlocksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimeBlocksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimeBlocksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimeBlocksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<int> startMinutes = const Value.absent(),
                Value<int> endMinutes = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> ruleText = const Value.absent(),
                Value<String?> linkedHabitId = const Value.absent(),
                Value<int> daysMask = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimeBlocksCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                startMinutes: startMinutes,
                endMinutes: endMinutes,
                title: title,
                ruleText: ruleText,
                linkedHabitId: linkedHabitId,
                daysMask: daysMask,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required int startMinutes,
                required int endMinutes,
                required String title,
                Value<String?> ruleText = const Value.absent(),
                Value<String?> linkedHabitId = const Value.absent(),
                Value<int> daysMask = const Value.absent(),
                Value<double> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimeBlocksCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                startMinutes: startMinutes,
                endMinutes: endMinutes,
                title: title,
                ruleText: ruleText,
                linkedHabitId: linkedHabitId,
                daysMask: daysMask,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TimeBlocksTable, TimeBlockRow>(table),
                  $$TimeBlocksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({linkedHabitId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (linkedHabitId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.linkedHabitId,
                        referencedTable: $$TimeBlocksTableReferences
                            ._linkedHabitIdTable(db),
                        referencedColumn: $$TimeBlocksTableReferences
                            ._linkedHabitIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TimeBlocksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TimeBlocksTable,
      TimeBlockRow,
      $$TimeBlocksTableFilterComposer,
      $$TimeBlocksTableOrderingComposer,
      $$TimeBlocksTableAnnotationComposer,
      $$TimeBlocksTableCreateCompanionBuilder,
      $$TimeBlocksTableUpdateCompanionBuilder,
      (TimeBlockRow, $$TimeBlocksTableReferences),
      TimeBlockRow,
      PrefetchHooks Function({bool linkedHabitId})
    >;
typedef $$PeriodReviewsTableCreateCompanionBuilder =
    PeriodReviewsCompanion Function({
      required String id,
      required int updatedAt,
      Value<int?> deletedAt,
      required String deviceId,
      Value<bool> isDirty,
      Value<ReviewPeriodType> periodType,
      required String periodKey,
      Value<String?> wins,
      Value<String?> leaks,
      Value<String?> nextFocus,
      Value<int> rowid,
    });
typedef $$PeriodReviewsTableUpdateCompanionBuilder =
    PeriodReviewsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int?> deletedAt,
      Value<String> deviceId,
      Value<bool> isDirty,
      Value<ReviewPeriodType> periodType,
      Value<String> periodKey,
      Value<String?> wins,
      Value<String?> leaks,
      Value<String?> nextFocus,
      Value<int> rowid,
    });

class $$PeriodReviewsTableFilterComposer
    extends Composer<_$AppDatabase, $PeriodReviewsTable> {
  $$PeriodReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ReviewPeriodType, ReviewPeriodType, String>
  get periodType => $composableBuilder(
    column: $table.periodType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get periodKey => $composableBuilder(
    column: $table.periodKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get wins => $composableBuilder(
    column: $table.wins,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get leaks => $composableBuilder(
    column: $table.leaks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextFocus => $composableBuilder(
    column: $table.nextFocus,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PeriodReviewsTableOrderingComposer
    extends Composer<_$AppDatabase, $PeriodReviewsTable> {
  $$PeriodReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodType => $composableBuilder(
    column: $table.periodType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodKey => $composableBuilder(
    column: $table.periodKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get wins => $composableBuilder(
    column: $table.wins,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get leaks => $composableBuilder(
    column: $table.leaks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextFocus => $composableBuilder(
    column: $table.nextFocus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PeriodReviewsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PeriodReviewsTable> {
  $$PeriodReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ReviewPeriodType, String> get periodType =>
      $composableBuilder(
        column: $table.periodType,
        builder: (column) => column,
      );

  GeneratedColumn<String> get periodKey =>
      $composableBuilder(column: $table.periodKey, builder: (column) => column);

  GeneratedColumn<String> get wins =>
      $composableBuilder(column: $table.wins, builder: (column) => column);

  GeneratedColumn<String> get leaks =>
      $composableBuilder(column: $table.leaks, builder: (column) => column);

  GeneratedColumn<String> get nextFocus =>
      $composableBuilder(column: $table.nextFocus, builder: (column) => column);
}

class $$PeriodReviewsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PeriodReviewsTable,
          PeriodReviewRow,
          $$PeriodReviewsTableFilterComposer,
          $$PeriodReviewsTableOrderingComposer,
          $$PeriodReviewsTableAnnotationComposer,
          $$PeriodReviewsTableCreateCompanionBuilder,
          $$PeriodReviewsTableUpdateCompanionBuilder,
          (
            PeriodReviewRow,
            BaseReferences<_$AppDatabase, $PeriodReviewsTable, PeriodReviewRow>,
          ),
          PeriodReviewRow,
          PrefetchHooks Function()
        > {
  $$PeriodReviewsTableTableManager(_$AppDatabase db, $PeriodReviewsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeriodReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeriodReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeriodReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<ReviewPeriodType> periodType = const Value.absent(),
                Value<String> periodKey = const Value.absent(),
                Value<String?> wins = const Value.absent(),
                Value<String?> leaks = const Value.absent(),
                Value<String?> nextFocus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeriodReviewsCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                periodType: periodType,
                periodKey: periodKey,
                wins: wins,
                leaks: leaks,
                nextFocus: nextFocus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                Value<ReviewPeriodType> periodType = const Value.absent(),
                required String periodKey,
                Value<String?> wins = const Value.absent(),
                Value<String?> leaks = const Value.absent(),
                Value<String?> nextFocus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeriodReviewsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                periodType: periodType,
                periodKey: periodKey,
                wins: wins,
                leaks: leaks,
                nextFocus: nextFocus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PeriodReviewsTable, PeriodReviewRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PeriodReviewsTable,
                    PeriodReviewRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PeriodReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PeriodReviewsTable,
      PeriodReviewRow,
      $$PeriodReviewsTableFilterComposer,
      $$PeriodReviewsTableOrderingComposer,
      $$PeriodReviewsTableAnnotationComposer,
      $$PeriodReviewsTableCreateCompanionBuilder,
      $$PeriodReviewsTableUpdateCompanionBuilder,
      (
        PeriodReviewRow,
        BaseReferences<_$AppDatabase, $PeriodReviewsTable, PeriodReviewRow>,
      ),
      PeriodReviewRow,
      PrefetchHooks Function()
    >;
typedef $$HabitTemplatesTableCreateCompanionBuilder =
    HabitTemplatesCompanion Function({
      required String id,
      required int updatedAt,
      Value<int?> deletedAt,
      required String deviceId,
      Value<bool> isDirty,
      required String name,
      required String payloadJson,
      Value<int> rowid,
    });
typedef $$HabitTemplatesTableUpdateCompanionBuilder =
    HabitTemplatesCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int?> deletedAt,
      Value<String> deviceId,
      Value<bool> isDirty,
      Value<String> name,
      Value<String> payloadJson,
      Value<int> rowid,
    });

class $$HabitTemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $HabitTemplatesTable> {
  $$HabitTemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HabitTemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $HabitTemplatesTable> {
  $$HabitTemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDirty => $composableBuilder(
    column: $table.isDirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HabitTemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HabitTemplatesTable> {
  $$HabitTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );
}

class $$HabitTemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HabitTemplatesTable,
          HabitTemplateRow,
          $$HabitTemplatesTableFilterComposer,
          $$HabitTemplatesTableOrderingComposer,
          $$HabitTemplatesTableAnnotationComposer,
          $$HabitTemplatesTableCreateCompanionBuilder,
          $$HabitTemplatesTableUpdateCompanionBuilder,
          (
            HabitTemplateRow,
            BaseReferences<
              _$AppDatabase,
              $HabitTemplatesTable,
              HabitTemplateRow
            >,
          ),
          HabitTemplateRow,
          PrefetchHooks Function()
        > {
  $$HabitTemplatesTableTableManager(
    _$AppDatabase db,
    $HabitTemplatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HabitTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HabitTemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HabitTemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> isDirty = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HabitTemplatesCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                name: name,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<int?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<bool> isDirty = const Value.absent(),
                required String name,
                required String payloadJson,
                Value<int> rowid = const Value.absent(),
              }) => HabitTemplatesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                isDirty: isDirty,
                name: name,
                payloadJson: payloadJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HabitTemplatesTable, HabitTemplateRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $HabitTemplatesTable,
                    HabitTemplateRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HabitTemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HabitTemplatesTable,
      HabitTemplateRow,
      $$HabitTemplatesTableFilterComposer,
      $$HabitTemplatesTableOrderingComposer,
      $$HabitTemplatesTableAnnotationComposer,
      $$HabitTemplatesTableCreateCompanionBuilder,
      $$HabitTemplatesTableUpdateCompanionBuilder,
      (
        HabitTemplateRow,
        BaseReferences<_$AppDatabase, $HabitTemplatesTable, HabitTemplateRow>,
      ),
      HabitTemplateRow,
      PrefetchHooks Function()
    >;
typedef $$DeviceStateTableTableCreateCompanionBuilder =
    DeviceStateTableCompanion Function({
      required String id,
      required String deviceId,
      Value<double?> windowX,
      Value<double?> windowY,
      Value<double?> windowWidth,
      Value<double?> windowHeight,
      Value<String> notificationPermissionState,
      Value<int?> lastAutoBackupAt,
      Value<String> userName,
      Value<bool> hasSeenTutorial,
      Value<int> rowid,
    });
typedef $$DeviceStateTableTableUpdateCompanionBuilder =
    DeviceStateTableCompanion Function({
      Value<String> id,
      Value<String> deviceId,
      Value<double?> windowX,
      Value<double?> windowY,
      Value<double?> windowWidth,
      Value<double?> windowHeight,
      Value<String> notificationPermissionState,
      Value<int?> lastAutoBackupAt,
      Value<String> userName,
      Value<bool> hasSeenTutorial,
      Value<int> rowid,
    });

class $$DeviceStateTableTableFilterComposer
    extends Composer<_$AppDatabase, $DeviceStateTableTable> {
  $$DeviceStateTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get windowX => $composableBuilder(
    column: $table.windowX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get windowY => $composableBuilder(
    column: $table.windowY,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get windowWidth => $composableBuilder(
    column: $table.windowWidth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get windowHeight => $composableBuilder(
    column: $table.windowHeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notificationPermissionState => $composableBuilder(
    column: $table.notificationPermissionState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastAutoBackupAt => $composableBuilder(
    column: $table.lastAutoBackupAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasSeenTutorial => $composableBuilder(
    column: $table.hasSeenTutorial,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DeviceStateTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DeviceStateTableTable> {
  $$DeviceStateTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get windowX => $composableBuilder(
    column: $table.windowX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get windowY => $composableBuilder(
    column: $table.windowY,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get windowWidth => $composableBuilder(
    column: $table.windowWidth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get windowHeight => $composableBuilder(
    column: $table.windowHeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notificationPermissionState => $composableBuilder(
    column: $table.notificationPermissionState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastAutoBackupAt => $composableBuilder(
    column: $table.lastAutoBackupAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasSeenTutorial => $composableBuilder(
    column: $table.hasSeenTutorial,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DeviceStateTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeviceStateTableTable> {
  $$DeviceStateTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<double> get windowX =>
      $composableBuilder(column: $table.windowX, builder: (column) => column);

  GeneratedColumn<double> get windowY =>
      $composableBuilder(column: $table.windowY, builder: (column) => column);

  GeneratedColumn<double> get windowWidth => $composableBuilder(
    column: $table.windowWidth,
    builder: (column) => column,
  );

  GeneratedColumn<double> get windowHeight => $composableBuilder(
    column: $table.windowHeight,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notificationPermissionState => $composableBuilder(
    column: $table.notificationPermissionState,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastAutoBackupAt => $composableBuilder(
    column: $table.lastAutoBackupAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<bool> get hasSeenTutorial => $composableBuilder(
    column: $table.hasSeenTutorial,
    builder: (column) => column,
  );
}

class $$DeviceStateTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeviceStateTableTable,
          DeviceStateRow,
          $$DeviceStateTableTableFilterComposer,
          $$DeviceStateTableTableOrderingComposer,
          $$DeviceStateTableTableAnnotationComposer,
          $$DeviceStateTableTableCreateCompanionBuilder,
          $$DeviceStateTableTableUpdateCompanionBuilder,
          (
            DeviceStateRow,
            BaseReferences<
              _$AppDatabase,
              $DeviceStateTableTable,
              DeviceStateRow
            >,
          ),
          DeviceStateRow,
          PrefetchHooks Function()
        > {
  $$DeviceStateTableTableTableManager(
    _$AppDatabase db,
    $DeviceStateTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeviceStateTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeviceStateTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeviceStateTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<double?> windowX = const Value.absent(),
                Value<double?> windowY = const Value.absent(),
                Value<double?> windowWidth = const Value.absent(),
                Value<double?> windowHeight = const Value.absent(),
                Value<String> notificationPermissionState =
                    const Value.absent(),
                Value<int?> lastAutoBackupAt = const Value.absent(),
                Value<String> userName = const Value.absent(),
                Value<bool> hasSeenTutorial = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeviceStateTableCompanion(
                id: id,
                deviceId: deviceId,
                windowX: windowX,
                windowY: windowY,
                windowWidth: windowWidth,
                windowHeight: windowHeight,
                notificationPermissionState: notificationPermissionState,
                lastAutoBackupAt: lastAutoBackupAt,
                userName: userName,
                hasSeenTutorial: hasSeenTutorial,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deviceId,
                Value<double?> windowX = const Value.absent(),
                Value<double?> windowY = const Value.absent(),
                Value<double?> windowWidth = const Value.absent(),
                Value<double?> windowHeight = const Value.absent(),
                Value<String> notificationPermissionState =
                    const Value.absent(),
                Value<int?> lastAutoBackupAt = const Value.absent(),
                Value<String> userName = const Value.absent(),
                Value<bool> hasSeenTutorial = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeviceStateTableCompanion.insert(
                id: id,
                deviceId: deviceId,
                windowX: windowX,
                windowY: windowY,
                windowWidth: windowWidth,
                windowHeight: windowHeight,
                notificationPermissionState: notificationPermissionState,
                lastAutoBackupAt: lastAutoBackupAt,
                userName: userName,
                hasSeenTutorial: hasSeenTutorial,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DeviceStateTableTable, DeviceStateRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DeviceStateTableTable,
                    DeviceStateRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DeviceStateTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeviceStateTableTable,
      DeviceStateRow,
      $$DeviceStateTableTableFilterComposer,
      $$DeviceStateTableTableOrderingComposer,
      $$DeviceStateTableTableAnnotationComposer,
      $$DeviceStateTableTableCreateCompanionBuilder,
      $$DeviceStateTableTableUpdateCompanionBuilder,
      (
        DeviceStateRow,
        BaseReferences<_$AppDatabase, $DeviceStateTableTable, DeviceStateRow>,
      ),
      DeviceStateRow,
      PrefetchHooks Function()
    >;
typedef $$SyncCursorsTableCreateCompanionBuilder =
    SyncCursorsCompanion Function({
      required String collectionName,
      Value<int> lastSyncedUpdatedAt,
      Value<int> rowid,
    });
typedef $$SyncCursorsTableUpdateCompanionBuilder =
    SyncCursorsCompanion Function({
      Value<String> collectionName,
      Value<int> lastSyncedUpdatedAt,
      Value<int> rowid,
    });

class $$SyncCursorsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncCursorsTable> {
  $$SyncCursorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get collectionName => $composableBuilder(
    column: $table.collectionName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSyncedUpdatedAt => $composableBuilder(
    column: $table.lastSyncedUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncCursorsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncCursorsTable> {
  $$SyncCursorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get collectionName => $composableBuilder(
    column: $table.collectionName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSyncedUpdatedAt => $composableBuilder(
    column: $table.lastSyncedUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncCursorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncCursorsTable> {
  $$SyncCursorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get collectionName => $composableBuilder(
    column: $table.collectionName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastSyncedUpdatedAt => $composableBuilder(
    column: $table.lastSyncedUpdatedAt,
    builder: (column) => column,
  );
}

class $$SyncCursorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncCursorsTable,
          SyncCursorRow,
          $$SyncCursorsTableFilterComposer,
          $$SyncCursorsTableOrderingComposer,
          $$SyncCursorsTableAnnotationComposer,
          $$SyncCursorsTableCreateCompanionBuilder,
          $$SyncCursorsTableUpdateCompanionBuilder,
          (
            SyncCursorRow,
            BaseReferences<_$AppDatabase, $SyncCursorsTable, SyncCursorRow>,
          ),
          SyncCursorRow,
          PrefetchHooks Function()
        > {
  $$SyncCursorsTableTableManager(_$AppDatabase db, $SyncCursorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncCursorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncCursorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncCursorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> collectionName = const Value.absent(),
                Value<int> lastSyncedUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncCursorsCompanion(
                collectionName: collectionName,
                lastSyncedUpdatedAt: lastSyncedUpdatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String collectionName,
                Value<int> lastSyncedUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncCursorsCompanion.insert(
                collectionName: collectionName,
                lastSyncedUpdatedAt: lastSyncedUpdatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncCursorsTable, SyncCursorRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncCursorsTable,
                    SyncCursorRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncCursorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncCursorsTable,
      SyncCursorRow,
      $$SyncCursorsTableFilterComposer,
      $$SyncCursorsTableOrderingComposer,
      $$SyncCursorsTableAnnotationComposer,
      $$SyncCursorsTableCreateCompanionBuilder,
      $$SyncCursorsTableUpdateCompanionBuilder,
      (
        SyncCursorRow,
        BaseReferences<_$AppDatabase, $SyncCursorsTable, SyncCursorRow>,
      ),
      SyncCursorRow,
      PrefetchHooks Function()
    >;
typedef $$TimerStatesTableCreateCompanionBuilder =
    TimerStatesCompanion Function({
      required String habitId,
      Value<int?> startedAtUtc,
      Value<int> accumulatedSeconds,
      Value<bool> isRunning,
      Value<PomodoroPhase?> pomodoroPhase,
      Value<int> pomodoroCompletedCycles,
      Value<int> rowid,
    });
typedef $$TimerStatesTableUpdateCompanionBuilder =
    TimerStatesCompanion Function({
      Value<String> habitId,
      Value<int?> startedAtUtc,
      Value<int> accumulatedSeconds,
      Value<bool> isRunning,
      Value<PomodoroPhase?> pomodoroPhase,
      Value<int> pomodoroCompletedCycles,
      Value<int> rowid,
    });

final class $$TimerStatesTableReferences
    extends BaseReferences<_$AppDatabase, $TimerStatesTable, TimerStateRow> {
  $$TimerStatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $HabitsTable _habitIdTable(_$AppDatabase db) =>
      db.habits.createAlias('timer_states__habit_id__habits__id');

  $$HabitsTableProcessedTableManager get habitId {
    final $_column = $_itemColumn<String>('habit_id')!;

    final manager = $$HabitsTableTableManager(
      $_db,
      $_db.habits,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_habitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TimerStatesTableFilterComposer
    extends Composer<_$AppDatabase, $TimerStatesTable> {
  $$TimerStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRunning => $composableBuilder(
    column: $table.isRunning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PomodoroPhase?, PomodoroPhase, String>
  get pomodoroPhase => $composableBuilder(
    column: $table.pomodoroPhase,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get pomodoroCompletedCycles => $composableBuilder(
    column: $table.pomodoroCompletedCycles,
    builder: (column) => ColumnFilters(column),
  );

  $$HabitsTableFilterComposer get habitId {
    final $$HabitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableFilterComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimerStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $TimerStatesTable> {
  $$TimerStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRunning => $composableBuilder(
    column: $table.isRunning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pomodoroPhase => $composableBuilder(
    column: $table.pomodoroPhase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pomodoroCompletedCycles => $composableBuilder(
    column: $table.pomodoroCompletedCycles,
    builder: (column) => ColumnOrderings(column),
  );

  $$HabitsTableOrderingComposer get habitId {
    final $$HabitsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableOrderingComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimerStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TimerStatesTable> {
  $$TimerStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRunning =>
      $composableBuilder(column: $table.isRunning, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PomodoroPhase?, String> get pomodoroPhase =>
      $composableBuilder(
        column: $table.pomodoroPhase,
        builder: (column) => column,
      );

  GeneratedColumn<int> get pomodoroCompletedCycles => $composableBuilder(
    column: $table.pomodoroCompletedCycles,
    builder: (column) => column,
  );

  $$HabitsTableAnnotationComposer get habitId {
    final $$HabitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitId,
      referencedTable: $db.habits,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitsTableAnnotationComposer(
            $db: $db,
            $table: $db.habits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimerStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TimerStatesTable,
          TimerStateRow,
          $$TimerStatesTableFilterComposer,
          $$TimerStatesTableOrderingComposer,
          $$TimerStatesTableAnnotationComposer,
          $$TimerStatesTableCreateCompanionBuilder,
          $$TimerStatesTableUpdateCompanionBuilder,
          (TimerStateRow, $$TimerStatesTableReferences),
          TimerStateRow,
          PrefetchHooks Function({bool habitId})
        > {
  $$TimerStatesTableTableManager(_$AppDatabase db, $TimerStatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimerStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimerStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimerStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> habitId = const Value.absent(),
                Value<int?> startedAtUtc = const Value.absent(),
                Value<int> accumulatedSeconds = const Value.absent(),
                Value<bool> isRunning = const Value.absent(),
                Value<PomodoroPhase?> pomodoroPhase = const Value.absent(),
                Value<int> pomodoroCompletedCycles = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimerStatesCompanion(
                habitId: habitId,
                startedAtUtc: startedAtUtc,
                accumulatedSeconds: accumulatedSeconds,
                isRunning: isRunning,
                pomodoroPhase: pomodoroPhase,
                pomodoroCompletedCycles: pomodoroCompletedCycles,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String habitId,
                Value<int?> startedAtUtc = const Value.absent(),
                Value<int> accumulatedSeconds = const Value.absent(),
                Value<bool> isRunning = const Value.absent(),
                Value<PomodoroPhase?> pomodoroPhase = const Value.absent(),
                Value<int> pomodoroCompletedCycles = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimerStatesCompanion.insert(
                habitId: habitId,
                startedAtUtc: startedAtUtc,
                accumulatedSeconds: accumulatedSeconds,
                isRunning: isRunning,
                pomodoroPhase: pomodoroPhase,
                pomodoroCompletedCycles: pomodoroCompletedCycles,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TimerStatesTable, TimerStateRow>(table),
                  $$TimerStatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({habitId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (habitId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.habitId,
                        referencedTable: $$TimerStatesTableReferences
                            ._habitIdTable(db),
                        referencedColumn: $$TimerStatesTableReferences
                            ._habitIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TimerStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TimerStatesTable,
      TimerStateRow,
      $$TimerStatesTableFilterComposer,
      $$TimerStatesTableOrderingComposer,
      $$TimerStatesTableAnnotationComposer,
      $$TimerStatesTableCreateCompanionBuilder,
      $$TimerStatesTableUpdateCompanionBuilder,
      (TimerStateRow, $$TimerStatesTableReferences),
      TimerStateRow,
      PrefetchHooks Function({bool habitId})
    >;
typedef $$ReminderHealthLogsTableCreateCompanionBuilder =
    ReminderHealthLogsCompanion Function({
      required String id,
      required int scheduledAtUtc,
      required int checkedAtUtc,
      required int notificationId,
      Value<bool> deliveredByOs,
      Value<bool?> userConfirmed,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$ReminderHealthLogsTableUpdateCompanionBuilder =
    ReminderHealthLogsCompanion Function({
      Value<String> id,
      Value<int> scheduledAtUtc,
      Value<int> checkedAtUtc,
      Value<int> notificationId,
      Value<bool> deliveredByOs,
      Value<bool?> userConfirmed,
      Value<String?> note,
      Value<int> rowid,
    });

class $$ReminderHealthLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderHealthLogsTable> {
  $$ReminderHealthLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scheduledAtUtc => $composableBuilder(
    column: $table.scheduledAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get checkedAtUtc => $composableBuilder(
    column: $table.checkedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deliveredByOs => $composableBuilder(
    column: $table.deliveredByOs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get userConfirmed => $composableBuilder(
    column: $table.userConfirmed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReminderHealthLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderHealthLogsTable> {
  $$ReminderHealthLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scheduledAtUtc => $composableBuilder(
    column: $table.scheduledAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get checkedAtUtc => $composableBuilder(
    column: $table.checkedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deliveredByOs => $composableBuilder(
    column: $table.deliveredByOs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get userConfirmed => $composableBuilder(
    column: $table.userConfirmed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReminderHealthLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderHealthLogsTable> {
  $$ReminderHealthLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get scheduledAtUtc => $composableBuilder(
    column: $table.scheduledAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get checkedAtUtc => $composableBuilder(
    column: $table.checkedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deliveredByOs => $composableBuilder(
    column: $table.deliveredByOs,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get userConfirmed => $composableBuilder(
    column: $table.userConfirmed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$ReminderHealthLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderHealthLogsTable,
          ReminderHealthLogRow,
          $$ReminderHealthLogsTableFilterComposer,
          $$ReminderHealthLogsTableOrderingComposer,
          $$ReminderHealthLogsTableAnnotationComposer,
          $$ReminderHealthLogsTableCreateCompanionBuilder,
          $$ReminderHealthLogsTableUpdateCompanionBuilder,
          (
            ReminderHealthLogRow,
            BaseReferences<
              _$AppDatabase,
              $ReminderHealthLogsTable,
              ReminderHealthLogRow
            >,
          ),
          ReminderHealthLogRow,
          PrefetchHooks Function()
        > {
  $$ReminderHealthLogsTableTableManager(
    _$AppDatabase db,
    $ReminderHealthLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderHealthLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderHealthLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderHealthLogsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> scheduledAtUtc = const Value.absent(),
                Value<int> checkedAtUtc = const Value.absent(),
                Value<int> notificationId = const Value.absent(),
                Value<bool> deliveredByOs = const Value.absent(),
                Value<bool?> userConfirmed = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderHealthLogsCompanion(
                id: id,
                scheduledAtUtc: scheduledAtUtc,
                checkedAtUtc: checkedAtUtc,
                notificationId: notificationId,
                deliveredByOs: deliveredByOs,
                userConfirmed: userConfirmed,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int scheduledAtUtc,
                required int checkedAtUtc,
                required int notificationId,
                Value<bool> deliveredByOs = const Value.absent(),
                Value<bool?> userConfirmed = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderHealthLogsCompanion.insert(
                id: id,
                scheduledAtUtc: scheduledAtUtc,
                checkedAtUtc: checkedAtUtc,
                notificationId: notificationId,
                deliveredByOs: deliveredByOs,
                userConfirmed: userConfirmed,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderHealthLogsTable, ReminderHealthLogRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ReminderHealthLogsTable,
                    ReminderHealthLogRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderHealthLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderHealthLogsTable,
      ReminderHealthLogRow,
      $$ReminderHealthLogsTableFilterComposer,
      $$ReminderHealthLogsTableOrderingComposer,
      $$ReminderHealthLogsTableAnnotationComposer,
      $$ReminderHealthLogsTableCreateCompanionBuilder,
      $$ReminderHealthLogsTableUpdateCompanionBuilder,
      (
        ReminderHealthLogRow,
        BaseReferences<
          _$AppDatabase,
          $ReminderHealthLogsTable,
          ReminderHealthLogRow
        >,
      ),
      ReminderHealthLogRow,
      PrefetchHooks Function()
    >;
typedef $$StudyDoubtsTableCreateCompanionBuilder =
    StudyDoubtsCompanion Function({
      required String id,
      required String title,
      Value<String?> details,
      Value<String?> imagePath,
      Value<int> reminderMinutes,
      Value<bool> isSolved,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<int?> deletedAt,
      Value<int> rowid,
    });
typedef $$StudyDoubtsTableUpdateCompanionBuilder =
    StudyDoubtsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String?> details,
      Value<String?> imagePath,
      Value<int> reminderMinutes,
      Value<bool> isSolved,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<int?> deletedAt,
      Value<int> rowid,
    });

class $$StudyDoubtsTableFilterComposer
    extends Composer<_$AppDatabase, $StudyDoubtsTable> {
  $$StudyDoubtsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinutes => $composableBuilder(
    column: $table.reminderMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSolved => $composableBuilder(
    column: $table.isSolved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StudyDoubtsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudyDoubtsTable> {
  $$StudyDoubtsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinutes => $composableBuilder(
    column: $table.reminderMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSolved => $composableBuilder(
    column: $table.isSolved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StudyDoubtsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudyDoubtsTable> {
  $$StudyDoubtsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<int> get reminderMinutes => $composableBuilder(
    column: $table.reminderMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSolved =>
      $composableBuilder(column: $table.isSolved, builder: (column) => column);

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$StudyDoubtsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudyDoubtsTable,
          StudyDoubtRow,
          $$StudyDoubtsTableFilterComposer,
          $$StudyDoubtsTableOrderingComposer,
          $$StudyDoubtsTableAnnotationComposer,
          $$StudyDoubtsTableCreateCompanionBuilder,
          $$StudyDoubtsTableUpdateCompanionBuilder,
          (
            StudyDoubtRow,
            BaseReferences<_$AppDatabase, $StudyDoubtsTable, StudyDoubtRow>,
          ),
          StudyDoubtRow,
          PrefetchHooks Function()
        > {
  $$StudyDoubtsTableTableManager(_$AppDatabase db, $StudyDoubtsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudyDoubtsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudyDoubtsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudyDoubtsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> details = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<int> reminderMinutes = const Value.absent(),
                Value<bool> isSolved = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudyDoubtsCompanion(
                id: id,
                title: title,
                details: details,
                imagePath: imagePath,
                reminderMinutes: reminderMinutes,
                isSolved: isSolved,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String?> details = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<int> reminderMinutes = const Value.absent(),
                Value<bool> isSolved = const Value.absent(),
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<int?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudyDoubtsCompanion.insert(
                id: id,
                title: title,
                details: details,
                imagePath: imagePath,
                reminderMinutes: reminderMinutes,
                isSolved: isSolved,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StudyDoubtsTable, StudyDoubtRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StudyDoubtsTable,
                    StudyDoubtRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StudyDoubtsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudyDoubtsTable,
      StudyDoubtRow,
      $$StudyDoubtsTableFilterComposer,
      $$StudyDoubtsTableOrderingComposer,
      $$StudyDoubtsTableAnnotationComposer,
      $$StudyDoubtsTableCreateCompanionBuilder,
      $$StudyDoubtsTableUpdateCompanionBuilder,
      (
        StudyDoubtRow,
        BaseReferences<_$AppDatabase, $StudyDoubtsTable, StudyDoubtRow>,
      ),
      StudyDoubtRow,
      PrefetchHooks Function()
    >;
typedef $$PriorityMockAlertsTableCreateCompanionBuilder =
    PriorityMockAlertsCompanion Function({
      required String id,
      required String title,
      Value<int> reminderMinutes,
      Value<int?> daysMask,
      Value<bool> isAlarmMode,
      Value<bool> isCompleted,
      required int updatedAtUtc,
      Value<int?> deletedAt,
      Value<int> rowid,
    });
typedef $$PriorityMockAlertsTableUpdateCompanionBuilder =
    PriorityMockAlertsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<int> reminderMinutes,
      Value<int?> daysMask,
      Value<bool> isAlarmMode,
      Value<bool> isCompleted,
      Value<int> updatedAtUtc,
      Value<int?> deletedAt,
      Value<int> rowid,
    });

class $$PriorityMockAlertsTableFilterComposer
    extends Composer<_$AppDatabase, $PriorityMockAlertsTable> {
  $$PriorityMockAlertsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinutes => $composableBuilder(
    column: $table.reminderMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysMask => $composableBuilder(
    column: $table.daysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAlarmMode => $composableBuilder(
    column: $table.isAlarmMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PriorityMockAlertsTableOrderingComposer
    extends Composer<_$AppDatabase, $PriorityMockAlertsTable> {
  $$PriorityMockAlertsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinutes => $composableBuilder(
    column: $table.reminderMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysMask => $composableBuilder(
    column: $table.daysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAlarmMode => $composableBuilder(
    column: $table.isAlarmMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PriorityMockAlertsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PriorityMockAlertsTable> {
  $$PriorityMockAlertsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get reminderMinutes => $composableBuilder(
    column: $table.reminderMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get daysMask =>
      $composableBuilder(column: $table.daysMask, builder: (column) => column);

  GeneratedColumn<bool> get isAlarmMode => $composableBuilder(
    column: $table.isAlarmMode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$PriorityMockAlertsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PriorityMockAlertsTable,
          PriorityMockAlertRow,
          $$PriorityMockAlertsTableFilterComposer,
          $$PriorityMockAlertsTableOrderingComposer,
          $$PriorityMockAlertsTableAnnotationComposer,
          $$PriorityMockAlertsTableCreateCompanionBuilder,
          $$PriorityMockAlertsTableUpdateCompanionBuilder,
          (
            PriorityMockAlertRow,
            BaseReferences<
              _$AppDatabase,
              $PriorityMockAlertsTable,
              PriorityMockAlertRow
            >,
          ),
          PriorityMockAlertRow,
          PrefetchHooks Function()
        > {
  $$PriorityMockAlertsTableTableManager(
    _$AppDatabase db,
    $PriorityMockAlertsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PriorityMockAlertsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PriorityMockAlertsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PriorityMockAlertsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> reminderMinutes = const Value.absent(),
                Value<int?> daysMask = const Value.absent(),
                Value<bool> isAlarmMode = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PriorityMockAlertsCompanion(
                id: id,
                title: title,
                reminderMinutes: reminderMinutes,
                daysMask: daysMask,
                isAlarmMode: isAlarmMode,
                isCompleted: isCompleted,
                updatedAtUtc: updatedAtUtc,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<int> reminderMinutes = const Value.absent(),
                Value<int?> daysMask = const Value.absent(),
                Value<bool> isAlarmMode = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                required int updatedAtUtc,
                Value<int?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PriorityMockAlertsCompanion.insert(
                id: id,
                title: title,
                reminderMinutes: reminderMinutes,
                daysMask: daysMask,
                isAlarmMode: isAlarmMode,
                isCompleted: isCompleted,
                updatedAtUtc: updatedAtUtc,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PriorityMockAlertsTable, PriorityMockAlertRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $PriorityMockAlertsTable,
                    PriorityMockAlertRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PriorityMockAlertsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PriorityMockAlertsTable,
      PriorityMockAlertRow,
      $$PriorityMockAlertsTableFilterComposer,
      $$PriorityMockAlertsTableOrderingComposer,
      $$PriorityMockAlertsTableAnnotationComposer,
      $$PriorityMockAlertsTableCreateCompanionBuilder,
      $$PriorityMockAlertsTableUpdateCompanionBuilder,
      (
        PriorityMockAlertRow,
        BaseReferences<
          _$AppDatabase,
          $PriorityMockAlertsTable,
          PriorityMockAlertRow
        >,
      ),
      PriorityMockAlertRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$HabitsTableTableManager get habits =>
      $$HabitsTableTableManager(_db, _db.habits);
  $$HabitLogsTableTableManager get habitLogs =>
      $$HabitLogsTableTableManager(_db, _db.habitLogs);
  $$AppSettingsTableTableTableManager get appSettingsTable =>
      $$AppSettingsTableTableTableManager(_db, _db.appSettingsTable);
  $$SubjectsTableTableManager get subjects =>
      $$SubjectsTableTableManager(_db, _db.subjects);
  $$ChaptersTableTableManager get chapters =>
      $$ChaptersTableTableManager(_db, _db.chapters);
  $$TimeSessionsTableTableManager get timeSessions =>
      $$TimeSessionsTableTableManager(_db, _db.timeSessions);
  $$TestAttemptsTableTableManager get testAttempts =>
      $$TestAttemptsTableTableManager(_db, _db.testAttempts);
  $$ErrorNotesTableTableManager get errorNotes =>
      $$ErrorNotesTableTableManager(_db, _db.errorNotes);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db, _db.exercises);
  $$WorkoutSessionsTableTableManager get workoutSessions =>
      $$WorkoutSessionsTableTableManager(_db, _db.workoutSessions);
  $$SetEntriesTableTableManager get setEntries =>
      $$SetEntriesTableTableManager(_db, _db.setEntries);
  $$ExamGoalsTableTableManager get examGoals =>
      $$ExamGoalsTableTableManager(_db, _db.examGoals);
  $$ExamPhasesTableTableManager get examPhases =>
      $$ExamPhasesTableTableManager(_db, _db.examPhases);
  $$TimeBlocksTableTableManager get timeBlocks =>
      $$TimeBlocksTableTableManager(_db, _db.timeBlocks);
  $$PeriodReviewsTableTableManager get periodReviews =>
      $$PeriodReviewsTableTableManager(_db, _db.periodReviews);
  $$HabitTemplatesTableTableManager get habitTemplates =>
      $$HabitTemplatesTableTableManager(_db, _db.habitTemplates);
  $$DeviceStateTableTableTableManager get deviceStateTable =>
      $$DeviceStateTableTableTableManager(_db, _db.deviceStateTable);
  $$SyncCursorsTableTableManager get syncCursors =>
      $$SyncCursorsTableTableManager(_db, _db.syncCursors);
  $$TimerStatesTableTableManager get timerStates =>
      $$TimerStatesTableTableManager(_db, _db.timerStates);
  $$ReminderHealthLogsTableTableManager get reminderHealthLogs =>
      $$ReminderHealthLogsTableTableManager(_db, _db.reminderHealthLogs);
  $$StudyDoubtsTableTableManager get studyDoubts =>
      $$StudyDoubtsTableTableManager(_db, _db.studyDoubts);
  $$PriorityMockAlertsTableTableManager get priorityMockAlerts =>
      $$PriorityMockAlertsTableTableManager(_db, _db.priorityMockAlerts);
}
