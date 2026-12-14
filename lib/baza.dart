import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
part 'baza.g.dart';

/// Tablica zadatci u lokalnoj SQLite bazi.
@DataClassName('ZadatakRed')
class Zadatci extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get naslov => text().withLength(min: 3, max: 200)();
  BoolColumn get zavrsen => boolean().withDefault(const Constant(false))();
}

@DriftDatabase(tables: [Zadatci])
class Baza extends _$Baza {
  /// Bez argumenta otvara datoteku zadatci.sqlite na uređaju;
  /// u testovima se predaje baza u memoriji.
  Baza([QueryExecutor? veza]) : super(veza ?? driftDatabase(name: 'zadatci'));
  @override
  int get schemaVersion => 1;
}
