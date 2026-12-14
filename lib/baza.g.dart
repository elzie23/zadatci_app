// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'baza.dart';

// ignore_for_file: type=lint
class $ZadatciTable extends Zadatci with TableInfo<$ZadatciTable, ZadatakRed> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ZadatciTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _naslovMeta = const VerificationMeta('naslov');
  @override
  late final GeneratedColumn<String> naslov = GeneratedColumn<String>(
    'naslov',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _zavrsenMeta = const VerificationMeta(
    'zavrsen',
  );
  @override
  late final GeneratedColumn<bool> zavrsen = GeneratedColumn<bool>(
    'zavrsen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("zavrsen" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, naslov, zavrsen];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'zadatci';
  @override
  VerificationContext validateIntegrity(
    Insertable<ZadatakRed> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('naslov')) {
      context.handle(
        _naslovMeta,
        naslov.isAcceptableOrUnknown(data['naslov']!, _naslovMeta),
      );
    } else if (isInserting) {
      context.missing(_naslovMeta);
    }
    if (data.containsKey('zavrsen')) {
      context.handle(
        _zavrsenMeta,
        zavrsen.isAcceptableOrUnknown(data['zavrsen']!, _zavrsenMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ZadatakRed map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ZadatakRed(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      naslov: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}naslov'],
      )!,
      zavrsen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}zavrsen'],
      )!,
    );
  }

  @override
  $ZadatciTable createAlias(String alias) {
    return $ZadatciTable(attachedDatabase, alias);
  }
}

class ZadatakRed extends DataClass implements Insertable<ZadatakRed> {
  final int id;
  final String naslov;
  final bool zavrsen;
  const ZadatakRed({
    required this.id,
    required this.naslov,
    required this.zavrsen,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['naslov'] = Variable<String>(naslov);
    map['zavrsen'] = Variable<bool>(zavrsen);
    return map;
  }

  ZadatciCompanion toCompanion(bool nullToAbsent) {
    return ZadatciCompanion(
      id: Value(id),
      naslov: Value(naslov),
      zavrsen: Value(zavrsen),
    );
  }

  factory ZadatakRed.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ZadatakRed(
      id: serializer.fromJson<int>(json['id']),
      naslov: serializer.fromJson<String>(json['naslov']),
      zavrsen: serializer.fromJson<bool>(json['zavrsen']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'naslov': serializer.toJson<String>(naslov),
      'zavrsen': serializer.toJson<bool>(zavrsen),
    };
  }

  ZadatakRed copyWith({int? id, String? naslov, bool? zavrsen}) => ZadatakRed(
    id: id ?? this.id,
    naslov: naslov ?? this.naslov,
    zavrsen: zavrsen ?? this.zavrsen,
  );
  ZadatakRed copyWithCompanion(ZadatciCompanion data) {
    return ZadatakRed(
      id: data.id.present ? data.id.value : this.id,
      naslov: data.naslov.present ? data.naslov.value : this.naslov,
      zavrsen: data.zavrsen.present ? data.zavrsen.value : this.zavrsen,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ZadatakRed(')
          ..write('id: $id, ')
          ..write('naslov: $naslov, ')
          ..write('zavrsen: $zavrsen')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, naslov, zavrsen);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ZadatakRed &&
          other.id == this.id &&
          other.naslov == this.naslov &&
          other.zavrsen == this.zavrsen);
}

class ZadatciCompanion extends UpdateCompanion<ZadatakRed> {
  final Value<int> id;
  final Value<String> naslov;
  final Value<bool> zavrsen;
  const ZadatciCompanion({
    this.id = const Value.absent(),
    this.naslov = const Value.absent(),
    this.zavrsen = const Value.absent(),
  });
  ZadatciCompanion.insert({
    this.id = const Value.absent(),
    required String naslov,
    this.zavrsen = const Value.absent(),
  }) : naslov = Value(naslov);
  static Insertable<ZadatakRed> custom({
    Expression<int>? id,
    Expression<String>? naslov,
    Expression<bool>? zavrsen,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (naslov != null) 'naslov': naslov,
      if (zavrsen != null) 'zavrsen': zavrsen,
    });
  }

  ZadatciCompanion copyWith({
    Value<int>? id,
    Value<String>? naslov,
    Value<bool>? zavrsen,
  }) {
    return ZadatciCompanion(
      id: id ?? this.id,
      naslov: naslov ?? this.naslov,
      zavrsen: zavrsen ?? this.zavrsen,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (naslov.present) {
      map['naslov'] = Variable<String>(naslov.value);
    }
    if (zavrsen.present) {
      map['zavrsen'] = Variable<bool>(zavrsen.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ZadatciCompanion(')
          ..write('id: $id, ')
          ..write('naslov: $naslov, ')
          ..write('zavrsen: $zavrsen')
          ..write(')'))
        .toString();
  }
}

abstract class _$Baza extends GeneratedDatabase {
  _$Baza(QueryExecutor e) : super(e);
  $BazaManager get managers => $BazaManager(this);
  late final $ZadatciTable zadatci = $ZadatciTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [zadatci];
}

typedef $$ZadatciTableCreateCompanionBuilder = ZadatciCompanion Function({
  Value<int> id,
  required String naslov,
  Value<bool> zavrsen,
});
typedef $$ZadatciTableUpdateCompanionBuilder = ZadatciCompanion Function({
  Value<int> id,
  Value<String> naslov,
  Value<bool> zavrsen,
});

class $$ZadatciTableFilterComposer extends Composer<_$Baza, $ZadatciTable> {
  $$ZadatciTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get naslov => $composableBuilder(
    column: $table.naslov,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get zavrsen => $composableBuilder(
    column: $table.zavrsen,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ZadatciTableOrderingComposer extends Composer<_$Baza, $ZadatciTable> {
  $$ZadatciTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get naslov => $composableBuilder(
    column: $table.naslov,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get zavrsen => $composableBuilder(
    column: $table.zavrsen,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ZadatciTableAnnotationComposer extends Composer<_$Baza, $ZadatciTable> {
  $$ZadatciTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get naslov =>
      $composableBuilder(column: $table.naslov, builder: (column) => column);

  GeneratedColumn<bool> get zavrsen =>
      $composableBuilder(column: $table.zavrsen, builder: (column) => column);
}

class $$ZadatciTableTableManager
    extends
        RootTableManager<
          _$Baza,
          $ZadatciTable,
          ZadatakRed,
          $$ZadatciTableFilterComposer,
          $$ZadatciTableOrderingComposer,
          $$ZadatciTableAnnotationComposer,
          $$ZadatciTableCreateCompanionBuilder,
          $$ZadatciTableUpdateCompanionBuilder,
          (ZadatakRed, BaseReferences<_$Baza, $ZadatciTable, ZadatakRed>),
          ZadatakRed,
          PrefetchHooks Function()
        > {
  $$ZadatciTableTableManager(_$Baza db, $ZadatciTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ZadatciTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ZadatciTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ZadatciTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> naslov = const Value.absent(),
            Value<bool> zavrsen = const Value.absent(),
          }) => ZadatciCompanion(id: id, naslov: naslov, zavrsen: zavrsen),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String naslov,
                Value<bool> zavrsen = const Value.absent(),
              }) => ZadatciCompanion.insert(
                id: id,
                naslov: naslov,
                zavrsen: zavrsen,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ZadatciTable, ZadatakRed>(table),
                  BaseReferences<_$Baza, $ZadatciTable, ZadatakRed>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ZadatciTableProcessedTableManager =
    ProcessedTableManager<
      _$Baza,
      $ZadatciTable,
      ZadatakRed,
      $$ZadatciTableFilterComposer,
      $$ZadatciTableOrderingComposer,
      $$ZadatciTableAnnotationComposer,
      $$ZadatciTableCreateCompanionBuilder,
      $$ZadatciTableUpdateCompanionBuilder,
      (ZadatakRed, BaseReferences<_$Baza, $ZadatciTable, ZadatakRed>),
      ZadatakRed,
      PrefetchHooks Function()
    >;

class $BazaManager {
  final _$Baza _db;
  $BazaManager(this._db);
  $$ZadatciTableTableManager get zadatci =>
      $$ZadatciTableTableManager(_db, _db.zadatci);
}
