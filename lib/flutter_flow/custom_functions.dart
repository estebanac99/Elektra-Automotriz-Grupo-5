import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

double totalCarritoCompras(List<PartsStruct> itemsCarrito) {
  double total = 0.0;

  for (var item in itemsCarrito) {
    double precioItem = item.precio ?? 0.0;

    int cantidadItem = item.cantTotal ?? 0;

    total += precioItem * cantidadItem;
  }

  return total;
}

String newUrl(
  List<PartsStruct> listPedido,
  double total,
) {
  String phone = '50661449442'; // Número de teléfono
  String baseUrl = 'https://api.whatsapp.com/send?phone=$phone&text=';

  StringBuffer mensaje = StringBuffer();
  mensaje.writeln(
      'Hola, deseo el siguiente pedido:'); // Uso de writeln para salto de línea

  for (var item in listPedido) {
    mensaje.writeln(
        '- ${item.cantTotal} - ${item.nombre} - ( ${item.marca} ) - ${item.modelo} - ${item.anio} - ₡ ${item.precio}');
  }

  mensaje.write('Total: \$$total');

  String mensajeCodificado = Uri.encodeComponent(mensaje.toString());

  String url = baseUrl + mensajeCodificado;
  return url;
}
