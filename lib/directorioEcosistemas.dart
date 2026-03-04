import 'package:practicaexamen/ecosistema.dart';

class Directorioecosistemas {
  List<Ecosistema> _ecosistemas;
  List<Ecosistema> get ecosistema => _ecosistemas;

  Directorioecosistemas({List<Ecosistema>? ecosistemas})
    : _ecosistemas = ecosistemas ?? [];

  @override
  String toString() {
    return [
      "DirectorioEcosistemas(",
      ..._ecosistemas.map(
        (e) => e.toString().split("\n").map((e) => "\t$e").join("\n"),
      ),
      ")",
    ].join("\n");
  }

  Directorioecosistemas copyWith({List<Ecosistema>? ecosistemas}) {
    return Directorioecosistemas(
      ecosistemas: _ecosistemas.map((e) => e.copyWith()).toList(),
    );
  }

  List<Map<String, dynamic>> toJson() {
    return _ecosistemas.map((e) => e.toJson()).toList();
  }

  factory Directorioecosistemas.fromJson(List<Map<String, dynamic>> data) {
    return Directorioecosistemas(
      ecosistemas: data
          .map((ecosistemaData) => Ecosistema.fromJson(ecosistemaData))
          .toList(),
    );
  }

  // NIVEL 1 — Consultas básicas

  int get totalEcosistemas => _ecosistemas.length;

  List<Ecosistema> get protegidos =>
      _ecosistemas.where((e) => e.protegido).toList();

  List<Ecosistema> get artificiales =>
      _ecosistemas.where((e) => e.tipo == TipoEcosistema.artificial).toList();

  List<String> get nombreEcosistemasAcuaticos => _ecosistemas
      .where((e) => e.tipo == TipoEcosistema.acuatico)
      .map((e) => e.nombre)
      .toList();

  // NIVEL 2 — Consultas intermedias

  List<Ecosistema> get terrestresNoProtegidos => _ecosistemas
      .where((e) => e.tipo == TipoEcosistema.terrestre && !e.protegido)
      .toList();

  List<String> get nombreYSuperficie => _ecosistemas
      .map(
        (e) =>
            "${e.nombre}: ${e.superficieKm2?.toStringAsFixed(2) ?? 'Desconocida'} km²",
      )
      .toList();

  List<Ecosistema> contieneEspecie(String especie) =>
      _ecosistemas.where((e) => e.especies.contains(especie)).toList();

  double get superficieTotalAcuatica => _ecosistemas
      .where((e) => e.tipo == TipoEcosistema.acuatico)
      .map((e) => e.superficieKm2 ?? 0)
      .fold(0, (a, b) => a + b);

  // NIVEL 3 — Consultas avanzadas

  Ecosistema? get terrestreMayorSuperficie {
    var terrestres = _ecosistemas
        .where((e) => e.tipo == TipoEcosistema.terrestre)
        .toList();
    if (terrestres.isEmpty) return null;
    terrestres.sort(
      (a, b) => (b.superficieKm2 ?? 0).compareTo(a.superficieKm2 ?? 0),
    );
    return terrestres.first;
  }

  Map<String, int> get conteoPorPais {
    var conteo = <String, int>{};
    for (var eco in _ecosistemas) {
      for (var pais in eco.paises) {
        conteo[pais] = (conteo[pais] ?? 0) + 1;
      }
    }
    return conteo;
  }

  List<Ecosistema> get protegidosOrdenados {
    var lista = _ecosistemas.where((e) => e.protegido).toList();
    lista.sort((a, b) {
      var cmp = (b.superficieKm2 ?? 0).compareTo(a.superficieKm2 ?? 0);
      if (cmp != 0) return cmp;
      return a.nombre.compareTo(b.nombre);
    });
    return lista;
  }

  Set<String> get especiesUnicas {
    var especies = <String>{};
    for (var e in _ecosistemas) {
      especies.addAll(e.especies);
    }
    return especies;
  }
}
