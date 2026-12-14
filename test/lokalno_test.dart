import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zadatci_app/baza.dart';
import 'package:zadatci_app/lokalni_izvor.dart';
import 'package:zadatci_app/memorijski_izvor.dart';
//import 'package:zadatci_app/predmemorirani_izvor.dart';
import 'package:zadatci_app/zadatci_izvor.dart';
import 'package:zadatci_app/zadatci_viewmodel.dart';

void main() {
  late Baza baza;
  late LokalniIzvor lokalno;
  setUp(() {
    baza = Baza(NativeDatabase.memory());
    lokalno = LokalniIzvor(baza);
  });
  tearDown(() => baza.close());
  test('lokalni CRUD', () async {
    final a = await lokalno.dodaj('Prvi zadatak');
    await lokalno.dodaj('Drugi zadatak');
    await lokalno.postaviZavrsen(a.id, true);
    var popis = await lokalno.dohvati();
    expect(popis.length, 2);
    expect(popis.first.zavrsen, isTrue);
    await lokalno.obrisi(a.id);
    popis = await lokalno.dohvati();
    expect(popis.map((z) => z.naslov), ['Drugi zadatak']);
  });
  test('prekratak naslov odbija baza', () async {
    expect(() => lokalno.dodaj('ab'), throwsA(anything));
  });
  test('prati šalje novi popis nakon promjene', () async {
    final tok = lokalno.prati();
    final ocekivano = expectLater(
      tok.map((p) => p.length),
      emitsInOrder([0, 1, 2]),
    );
    await Future<void>.delayed(Duration.zero);
    await lokalno.dodaj('Jedan zadatak');
    await Future<void>.delayed(Duration.zero);
    await lokalno.dodaj('Dva zadatka');
    await ocekivano;
  });
}
