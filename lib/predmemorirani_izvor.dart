import 'lokalni_izvor.dart';
import 'zadatak.dart';
import 'zadatci_izvor.dart';

/// Izvor koji spaja mrežu i lokalnu bazu:
/// čita s mreže i sprema kopiju, a bez mreže vraća zadnju kopiju.
/// Izmjene idu najprije na mrežu, pa tek nakon uspjeha u lokalnu bazu.
class PredmemoriraniIzvor implements ZadatciIzvor {
  final ZadatciIzvor _mreza;
  final LokalniIzvor _lokalno;
  bool _izvanMreze = false;

  PredmemoriraniIzvor(this._mreza, this._lokalno);

  /// True ako je zadnji dohvat došao iz lokalne kopije.
  bool get izvanMreze => _izvanMreze;
  @override
  Future<List<Zadatak>> dohvati() async {
    try {
      final popis = await _mreza.dohvati();
      await _lokalno.zamijeniSve(popis);
      _izvanMreze = false;
      return popis;
    } on ZadatciException {
      final kopija = await _lokalno.dohvati();
      if (kopija.isEmpty) rethrow;
      _izvanMreze = true;
      return kopija;
    }
  }

  @override
  Future<Zadatak> dodaj(String naslov) async {
    final novi = await _mreza.dodaj(naslov);
    await _lokalno.spremi(novi);
    return novi;
  }

  @override
  Future<void> postaviZavrsen(int id, bool zavrsen) async {
    await _mreza.postaviZavrsen(id, zavrsen);
    await _lokalno.postaviZavrsen(id, zavrsen);
  }

  @override
  Future<void> obrisi(int id) async {
    await _mreza.obrisi(id);
    await _lokalno.obrisi(id);
  }

  @override
  Future<void> postaviNaslov(int id, String naslov) async {
    await _mreza.postaviNaslov(id, naslov);
    await _lokalno.postaviNaslov(id, naslov);
  }
}
