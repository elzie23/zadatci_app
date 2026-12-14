import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zadatci_app/baza.dart';
import 'package:zadatci_app/lokalni_izvor.dart';
import 'package:zadatci_app/memorijski_izvor.dart';
import 'package:zadatci_app/predmemorirani_izvor.dart';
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
  test(
    'predmemorirani izvor: s mrežom sprema kopiju, bez mreže je vraća',
    () async {
      final mreza = MemorijskiIzvor(odgoda: Duration.zero);
      final izvor = PredmemoriraniIzvor(mreza, lokalno);
      final s = await izvor.dohvati();
      expect(s.length, 4);
      expect(izvor.izvanMreze, isFalse);
      expect((await lokalno.dohvati()).length, 4);
      mreza.neuspjeha = 1;
      final bez = await izvor.dohvati();
      expect(bez.length, 4);
      expect(izvor.izvanMreze, isTrue);
    },
  );
  test('bez mreže i bez kopije javlja pogrešku', () async {
    final izvor = PredmemoriraniIzvor(
      MemorijskiIzvor(odgoda: Duration.zero, neuspjeha: 1),
      lokalno,
    );
    expect(izvor.dohvati, throwsA(isA<ZadatciException>()));
  });
  test('isti ViewModel radi s predmemoriranim izvorom', () async {
    final vm = ZadatciViewModel(
      PredmemoriraniIzvor(MemorijskiIzvor(odgoda: Duration.zero), lokalno),
    );
    await vm.ucitaj();
    expect(vm.stanje, Stanje.uspjeh);
    expect(await vm.dodaj('Novi zadatak'), isTrue);
    expect((await lokalno.dohvati()).length, 5);
  });
  test('ViewModel javlja izvanMreze kad je popis iz kopije', () async {
    final mreza = MemorijskiIzvor(odgoda: Duration.zero);
    final vm = ZadatciViewModel(PredmemoriraniIzvor(mreza, lokalno));
    await vm.ucitaj();
    expect(vm.izvanMreze, isFalse);
    mreza.neuspjeha = 1;
    await vm.ucitaj();
    expect(vm.stanje, Stanje.uspjeh);
    expect(vm.izvanMreze, isTrue);
    expect(vm.ukupno, 4);
  });
}
