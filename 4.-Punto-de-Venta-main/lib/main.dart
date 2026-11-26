import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'datos/base_datos.dart';
import 'datos/repositorio_productos.dart';
import 'datos/repositorio_ventas.dart';
import 'presentacion/caja_viewmodel.dart';
import 'presentacion/pantalla_caja.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Solo para escritorio (no Web)
  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  // OJO: Si BaseDatos.abrir() usa sqflite normal en Web, aquí fallará en Chrome.
  // Para que funcione en Chrome necesitas configurar una fábrica web (ej. sqflite_common_ffi_web)
  // o manejar el caso kIsWeb dentro de BaseDatos.abrir().
  final db = await BaseDatos.abrir();
  final productos = RepositorioProductos(db);
  await productos.sembrarEjemplos();

  runApp(MaterialApp(
    title: 'Punto de Venta Dolores',
    theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
    home: PantallaCaja(vm: CajaViewModel(productos, RepositorioVentas(db))),
  ));
}
