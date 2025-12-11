// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<DocumentReference> agregarRepuesto(
    String nombre,
    String modelo,
    String marca,
    String anio,
    double precio,
    int stock,
    String motor,
    String descripcion,
    String referenciaCategoria,
    String imagen,
    bool isFavorite) async {
  // Add your function code here!
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final categoriaRef = firestore.doc('/categorias/$referenciaCategoria');

  final categoriaSnapshot = await categoriaRef.get();

  if (!categoriaSnapshot.exists) {
    throw Exception("La categoría con ID $referenciaCategoria no existe.");
  }

  final nombreCategoria = categoriaSnapshot.data()?['nombre'];

  final nuevoRepuesto = {
    'nombre': nombre,
    'modelo': modelo,
    'marca': marca,
    'anio': anio,
    'precio': precio,
    'stock': stock,
    'motor': motor,
    'descripcion': descripcion,
    'referenciaCategoria': referenciaCategoria,
    'imagen': imagen,
    'isFavorite': isFavorite,
    'categoria': nombreCategoria
  };

  try {
    final repuestosRef = firestore.collection('parts');
    final DocumentReference newDocRef = await repuestosRef.add(nuevoRepuesto);
    return newDocRef;
  } catch (e) {
    throw e;
  }
}
