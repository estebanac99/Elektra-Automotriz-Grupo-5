import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PartsRecord extends FirestoreRecord {
  PartsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "model" field.
  String? _model;
  String get model => _model ?? '';
  bool hasModel() => _model != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "precio" field.
  double? _precio;
  double get precio => _precio ?? 0.0;
  bool hasPrecio() => _precio != null;

  // "stock" field.
  int? _stock;
  int get stock => _stock ?? 0;
  bool hasStock() => _stock != null;

  // "marca" field.
  String? _marca;
  String get marca => _marca ?? '';
  bool hasMarca() => _marca != null;

  // "anio" field.
  String? _anio;
  String get anio => _anio ?? '';
  bool hasAnio() => _anio != null;

  // "imagen" field.
  String? _imagen;
  String get imagen => _imagen ?? '';
  bool hasImagen() => _imagen != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "categoriaRef" field.
  DocumentReference? _categoriaRef;
  DocumentReference? get categoriaRef => _categoriaRef;
  bool hasCategoriaRef() => _categoriaRef != null;

  // "motor" field.
  String? _motor;
  String get motor => _motor ?? '';
  bool hasMotor() => _motor != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "isFavorite" field.
  List<DocumentReference>? _isFavorite;
  List<DocumentReference> get isFavorite => _isFavorite ?? const [];
  bool hasIsFavorite() => _isFavorite != null;

  void _initializeFields() {
    _model = snapshotData['model'] as String?;
    _nombre = snapshotData['nombre'] as String?;
    _precio = castToType<double>(snapshotData['precio']);
    _stock = castToType<int>(snapshotData['stock']);
    _marca = snapshotData['marca'] as String?;
    _anio = snapshotData['anio'] as String?;
    _imagen = snapshotData['imagen'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
    _categoriaRef = snapshotData['categoriaRef'] as DocumentReference?;
    _motor = snapshotData['motor'] as String?;
    _categoria = snapshotData['categoria'] as String?;
    _isFavorite = getDataList(snapshotData['isFavorite']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('parts');

  static Stream<PartsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PartsRecord.fromSnapshot(s));

  static Future<PartsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PartsRecord.fromSnapshot(s));

  static PartsRecord fromSnapshot(DocumentSnapshot snapshot) => PartsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PartsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PartsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PartsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PartsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPartsRecordData({
  String? model,
  String? nombre,
  double? precio,
  int? stock,
  String? marca,
  String? anio,
  String? imagen,
  String? descripcion,
  DocumentReference? categoriaRef,
  String? motor,
  String? categoria,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'model': model,
      'nombre': nombre,
      'precio': precio,
      'stock': stock,
      'marca': marca,
      'anio': anio,
      'imagen': imagen,
      'descripcion': descripcion,
      'categoriaRef': categoriaRef,
      'motor': motor,
      'categoria': categoria,
    }.withoutNulls,
  );

  return firestoreData;
}

class PartsRecordDocumentEquality implements Equality<PartsRecord> {
  const PartsRecordDocumentEquality();

  @override
  bool equals(PartsRecord? e1, PartsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.model == e2?.model &&
        e1?.nombre == e2?.nombre &&
        e1?.precio == e2?.precio &&
        e1?.stock == e2?.stock &&
        e1?.marca == e2?.marca &&
        e1?.anio == e2?.anio &&
        e1?.imagen == e2?.imagen &&
        e1?.descripcion == e2?.descripcion &&
        e1?.categoriaRef == e2?.categoriaRef &&
        e1?.motor == e2?.motor &&
        e1?.categoria == e2?.categoria &&
        listEquality.equals(e1?.isFavorite, e2?.isFavorite);
  }

  @override
  int hash(PartsRecord? e) => const ListEquality().hash([
        e?.model,
        e?.nombre,
        e?.precio,
        e?.stock,
        e?.marca,
        e?.anio,
        e?.imagen,
        e?.descripcion,
        e?.categoriaRef,
        e?.motor,
        e?.categoria,
        e?.isFavorite
      ]);

  @override
  bool isValidKey(Object? o) => o is PartsRecord;
}
