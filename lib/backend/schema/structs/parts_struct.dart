// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PartsStruct extends FFFirebaseStruct {
  PartsStruct({
    int? id,
    String? nombre,
    String? marca,
    String? modelo,
    String? anio,
    double? precio,
    DocumentReference? idRepuesto,
    double? subTotal,
    int? cantTotal,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _nombre = nombre,
        _marca = marca,
        _modelo = modelo,
        _anio = anio,
        _precio = precio,
        _idRepuesto = idRepuesto,
        _subTotal = subTotal,
        _cantTotal = cantTotal,
        super(firestoreUtilData);

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "marca" field.
  String? _marca;
  String get marca => _marca ?? '';
  set marca(String? val) => _marca = val;

  bool hasMarca() => _marca != null;

  // "modelo" field.
  String? _modelo;
  String get modelo => _modelo ?? '';
  set modelo(String? val) => _modelo = val;

  bool hasModelo() => _modelo != null;

  // "anio" field.
  String? _anio;
  String get anio => _anio ?? '';
  set anio(String? val) => _anio = val;

  bool hasAnio() => _anio != null;

  // "precio" field.
  double? _precio;
  double get precio => _precio ?? 0.0;
  set precio(double? val) => _precio = val;

  void incrementPrecio(double amount) => precio = precio + amount;

  bool hasPrecio() => _precio != null;

  // "id_repuesto" field.
  DocumentReference? _idRepuesto;
  DocumentReference? get idRepuesto => _idRepuesto;
  set idRepuesto(DocumentReference? val) => _idRepuesto = val;

  bool hasIdRepuesto() => _idRepuesto != null;

  // "subTotal" field.
  double? _subTotal;
  double get subTotal => _subTotal ?? 0.0;
  set subTotal(double? val) => _subTotal = val;

  void incrementSubTotal(double amount) => subTotal = subTotal + amount;

  bool hasSubTotal() => _subTotal != null;

  // "cantTotal" field.
  int? _cantTotal;
  int get cantTotal => _cantTotal ?? 0;
  set cantTotal(int? val) => _cantTotal = val;

  void incrementCantTotal(int amount) => cantTotal = cantTotal + amount;

  bool hasCantTotal() => _cantTotal != null;

  static PartsStruct fromMap(Map<String, dynamic> data) => PartsStruct(
        id: castToType<int>(data['id']),
        nombre: data['nombre'] as String?,
        marca: data['marca'] as String?,
        modelo: data['modelo'] as String?,
        anio: data['anio'] as String?,
        precio: castToType<double>(data['precio']),
        idRepuesto: data['id_repuesto'] as DocumentReference?,
        subTotal: castToType<double>(data['subTotal']),
        cantTotal: castToType<int>(data['cantTotal']),
      );

  static PartsStruct? maybeFromMap(dynamic data) =>
      data is Map ? PartsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'nombre': _nombre,
        'marca': _marca,
        'modelo': _modelo,
        'anio': _anio,
        'precio': _precio,
        'id_repuesto': _idRepuesto,
        'subTotal': _subTotal,
        'cantTotal': _cantTotal,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'marca': serializeParam(
          _marca,
          ParamType.String,
        ),
        'modelo': serializeParam(
          _modelo,
          ParamType.String,
        ),
        'anio': serializeParam(
          _anio,
          ParamType.String,
        ),
        'precio': serializeParam(
          _precio,
          ParamType.double,
        ),
        'id_repuesto': serializeParam(
          _idRepuesto,
          ParamType.DocumentReference,
        ),
        'subTotal': serializeParam(
          _subTotal,
          ParamType.double,
        ),
        'cantTotal': serializeParam(
          _cantTotal,
          ParamType.int,
        ),
      }.withoutNulls;

  static PartsStruct fromSerializableMap(Map<String, dynamic> data) =>
      PartsStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        marca: deserializeParam(
          data['marca'],
          ParamType.String,
          false,
        ),
        modelo: deserializeParam(
          data['modelo'],
          ParamType.String,
          false,
        ),
        anio: deserializeParam(
          data['anio'],
          ParamType.String,
          false,
        ),
        precio: deserializeParam(
          data['precio'],
          ParamType.double,
          false,
        ),
        idRepuesto: deserializeParam(
          data['id_repuesto'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['parts'],
        ),
        subTotal: deserializeParam(
          data['subTotal'],
          ParamType.double,
          false,
        ),
        cantTotal: deserializeParam(
          data['cantTotal'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'PartsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PartsStruct &&
        id == other.id &&
        nombre == other.nombre &&
        marca == other.marca &&
        modelo == other.modelo &&
        anio == other.anio &&
        precio == other.precio &&
        idRepuesto == other.idRepuesto &&
        subTotal == other.subTotal &&
        cantTotal == other.cantTotal;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        nombre,
        marca,
        modelo,
        anio,
        precio,
        idRepuesto,
        subTotal,
        cantTotal
      ]);
}

PartsStruct createPartsStruct({
  int? id,
  String? nombre,
  String? marca,
  String? modelo,
  String? anio,
  double? precio,
  DocumentReference? idRepuesto,
  double? subTotal,
  int? cantTotal,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PartsStruct(
      id: id,
      nombre: nombre,
      marca: marca,
      modelo: modelo,
      anio: anio,
      precio: precio,
      idRepuesto: idRepuesto,
      subTotal: subTotal,
      cantTotal: cantTotal,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PartsStruct? updatePartsStruct(
  PartsStruct? parts, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    parts
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPartsStructData(
  Map<String, dynamic> firestoreData,
  PartsStruct? parts,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (parts == null) {
    return;
  }
  if (parts.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && parts.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final partsData = getPartsFirestoreData(parts, forFieldValue);
  final nestedData = partsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = parts.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPartsFirestoreData(
  PartsStruct? parts, [
  bool forFieldValue = false,
]) {
  if (parts == null) {
    return {};
  }
  final firestoreData = mapToFirestore(parts.toMap());

  // Add any Firestore field values
  parts.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPartsListFirestoreData(
  List<PartsStruct>? partss,
) =>
    partss?.map((e) => getPartsFirestoreData(e, true)).toList() ?? [];
