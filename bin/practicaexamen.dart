import 'dart:convert';
import 'package:practicaexamen/datos_ecosistema.dart';
import 'package:practicaexamen/directorioEcosistemas.dart';
import 'package:practicaexamen/ecosistema.dart';

void main(List<String> arguments) {
  Ecosistema amazonas = Ecosistema(
    nombre: "Selva Amazónica",
    tipo: TipoEcosistema.terrestre,
    superficieKm2: 5500000,
    especies: ["Jaguar", "Anaconda", "Guacamayo", "Piraña"],
    paises: ["Brasil", "Perú", "Colombia", "Bolivia", "Ecuador", "Venezuela"],
    protegido: true,
  );

  var copiaAmazonas = amazonas.copyWith(nombre: "Selva No Amazónica");

  print("$amazonas \n");
  print("$copiaAmazonas \n");

  var json = amazonas.toJson();

  print(JsonEncoder.withIndent(" ").convert(json));

  var amazonas2 = Ecosistema.fromJson(json);
  print(amazonas2);

  var dir = Directorioecosistemas(
    ecosistemas: [
      Ecosistema(nombre: "Selva Amazónica", tipo: TipoEcosistema.terrestre),
      Ecosistema(nombre: "Mar Caribe", tipo: TipoEcosistema.acuatico),
    ],
  );

  print(dir);
  print("\n--- JSON ---");
  print(dir.toJson());

  var copia = Directorioecosistemas.fromJson(dir.toJson());
  print("\n--- DESDE JSON ---");
  print(copia);


  print("=== CONSULTAS SOBRE ECOSISTEMAS ===\n");
  var directorio = Directorioecosistemas.fromJson(datosEcosistemas);

  print("=== Nivel 1 ===");
  print("Total de ecosistemas: ${directorio.totalEcosistemas}");
  print("Ecosistemas protegidos:");
  print(directorio.protegidos.map((e) => e.nombre).join(", "));
  print("Ecosistemas acuáticos:");
  print(directorio.nombreEcosistemasAcuaticos.join(", "));
  print("Cantidad de artificiales: ${directorio.artificiales}");

  print("\n=== Nivel 2 ===");
  print("Terrestres no protegidos:");
  print(directorio.terrestresNoProtegidos.map((e) => e.nombre).join(", "));
  print("Nombres y superficies:");
  print(directorio.nombreYSuperficie);
  print("Ecosistemas con Jaguar:");
  print(directorio.contieneEspecie("jaguar"));
  print("Superficie total acuáticos: ${directorio.superficieTotalAcuatica}");

  print("\n=== Nivel 3 ===");
  print("Terrestre con mayor superficie: ${directorio.terrestreMayorSuperficie?.nombre}");
  print("Conteo por país: ${directorio.conteoPorPais}");
  print("Protegidos ordenados:");
  print(directorio.protegidosOrdenados.map((e) => e.nombre).join(", "));
  print("Especies únicas:");
  print(directorio.especiesUnicas.join(", "));
}
