import 'package:drift/drift.dart';

import 'baza.dart';
import 'zadatak.dart';
import 'zadatci_izvor.dart';

/// Izvor koji čita i mijenja tablicu zadatci u lokalnoj SQLite bazi.
class LokalniIzvor implements ZadatciIzvor {
  final Baza _db;
  LokalniIzvor(this._db);
  Zadatak _uZadatak(ZadatakRed r) =>
      Zadatak(id: r.id, naslov: r.naslov, zavrsen: r.zavrsen);
  @override
  Future<List<Zadatak>> dohvati() async {
    final redovi = await (_db.select(
      _db.zadatci,
    )..orderBy([(t) => OrderingTerm(expression: t.id)])).get();
    return redovi.map(_uZadatak).toList();
  }

  /// Isti upit kao dohvati, ali kao tok: šalje novi popis pri svakoj promjeni.
  Stream<List<Zadatak>> prati() {
    final upit = _db.select(_db.zadatci)
      ..orderBy([(t) => OrderingTerm(expression: t.id)]);
    return upit.watch().map((redovi) => redovi.map(_uZadatak).toList());
  }

  @override
  Future<Zadatak> dodaj(String naslov) async {
    final red = await _db
        .into(_db.zadatci)
        .insertReturning(ZadatciCompanion.insert(naslov: naslov));
    return _uZadatak(red);
  }

  @override
  Future<void> postaviNaslov(int id, String naslov) async {
    await (_db.update(_db.zadatci)..where((t) => t.id.equals(id))).write(
      ZadatciCompanion(naslov: Value(naslov)),
    );
  }

  @override
  Future<void> postaviZavrsen(int id, bool zavrsen) async {
    await (_db.update(_db.zadatci)..where((t) => t.id.equals(id))).write(
      ZadatciCompanion(zavrsen: Value(zavrsen)),
    );
  }

  @override
  Future<void> obrisi(int id) async {
    await (_db.delete(_db.zadatci)..where((t) => t.id.equals(id))).go();
  }

  /// Sprema zadatak s poznatim id-em (npr. onaj koji je vratio Supabase).
  Future<void> spremi(Zadatak z) async {
    await _db
        .into(_db.zadatci)
        .insertOnConflictUpdate(
          ZadatciCompanion.insert(
            id: Value(z.id),
            naslov: z.naslov,
            zavrsen: Value(z.zavrsen),
          ),
        );
  }

  /// Lokalnu kopiju zamjenjuje popisom s poslužitelja, u jednoj transakciji.
  Future<void> zamijeniSve(List<Zadatak> popis) async {
    await _db.transaction(() async {
      await _db.delete(_db.zadatci).go();
      for (final z in popis) {
        await spremi(z);
      }
    });
  }
}
