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

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<String> guardarPedido(
  List<PartsStruct> listaPedidos,
  double total,
) async {
  try {
    // Obtener usuario actual
    User? currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      print("No hay usuario autenticado, no se guardará el pedido.");
      return "";
    }

    // Referencia del usuario
    final userRef =
        FirebaseFirestore.instance.collection('users').doc(currentUser.uid);

    // Convertir la lista a un formato adecuado para Firestore
    final List<Map<String, dynamic>> listaProductos = listaPedidos
        .map((item) => item.toMap())
        .toList()
        .cast<Map<String, dynamic>>();

    // Crear el mapa del pedido
    final Map<String, dynamic> newOrderData = {
      'user': userRef,
      'fecha': FieldValue.serverTimestamp(),
      'total': total,
      'list': listaProductos,
      'completado': false,
    };

    // Guardar documento en Firestore
    DocumentReference docRef = await FirebaseFirestore.instance
        .collection('list_pedidos')
        .add(newOrderData);

    print("Pedido guardado con ID: ${docRef.id}");

    return docRef.id; // ID del pedido creado
  } catch (e) {
    print("Error al guardar el pedido: $e");
    return "";
  }
}
