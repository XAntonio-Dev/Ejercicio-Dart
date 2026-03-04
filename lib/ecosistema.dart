enum TipoEcosistema { terrestre, acuatico, mixto, artificial }

class Ecosistema {
  String nombre;
  TipoEcosistema tipo;
  double? superficieKm2;
  List<String> especies;
  List<String> paises;
  bool protegido;

  Ecosistema({
    required this.nombre,
    required this.tipo,
    List<String>? especies,
    List<String>? paises,
    this.superficieKm2,
    this.protegido = false,
  }) : especies = especies ?? [],
       paises = paises ?? [];

  @override
  String toString() {
    return [
      "Ecosistema(",
      ...[
        "Nombre: $nombre",
        "Tipo: $tipo",
        if (superficieKm2 != null) "Superficie: $superficieKm2",
        if (protegido) "Es un ecosistema protegido",
        if (especies.isNotEmpty) "Especies: ${especies.join(", ")}",
        if (paises.isNotEmpty) "Paises: ${paises.join(", ")}",
      ].map((e) => "\t$e"),
      ")",
    ].join("\n");
  }

  Ecosistema copyWith({
    String? nombre,
    TipoEcosistema? tipo,
    double? superficieKm2,
    List<String>? especies,
    List<String>? paises,
    bool? protegido,
  }) {
    return Ecosistema(
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      superficieKm2: superficieKm2 ?? this.superficieKm2,
      protegido: protegido ?? this.protegido,
      especies: especies ?? List.from(this.especies),
      paises: paises ?? List.from(this.paises),
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {
      "nombre": nombre,
      "tipo": tipo.index,
      if (superficieKm2 != null) "superficieKm2": superficieKm2,
      if (protegido) "protegido": protegido,
      if (especies.isNotEmpty) "especies": List.from(especies),
      if (paises.isNotEmpty) "paises": List.from(paises),
    };

    return json;
  }

  factory Ecosistema.fromJson(Map<String, dynamic> data) {
    return Ecosistema(
      nombre: data["nombre"],
      tipo: TipoEcosistema.values[data["tipo"]],
      superficieKm2: data["superficieKm2"],
      protegido: data["protegido"] ?? false,
      especies: List.from(data["especies"] ?? []),
      paises: List.from(data["paises"] ?? []),
    );
  }
}
