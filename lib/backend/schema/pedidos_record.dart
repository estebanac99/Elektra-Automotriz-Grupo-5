import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PedidosRecord extends FirestoreRecord {
  PedidosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "id_pedido" field.
  int? _idPedido;
  int get idPedido => _idPedido ?? 0;
  bool hasIdPedido() => _idPedido != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "total" field.
  int? _total;
  int get total => _total ?? 0;
  bool hasTotal() => _total != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "completado" field.
  bool? _completado;
  bool get completado => _completado ?? false;
  bool hasCompletado() => _completado != null;

  void _initializeFields() {
    _idPedido = castToType<int>(snapshotData['id_pedido']);
    _fecha = snapshotData['fecha'] as DateTime?;
    _total = castToType<int>(snapshotData['total']);
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _completado = snapshotData['completado'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pedidos');

  static Stream<PedidosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PedidosRecord.fromSnapshot(s));

  static Future<PedidosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PedidosRecord.fromSnapshot(s));

  static PedidosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PedidosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PedidosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PedidosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PedidosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PedidosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPedidosRecordData({
  int? idPedido,
  DateTime? fecha,
  int? total,
  DocumentReference? userRef,
  bool? completado,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'id_pedido': idPedido,
      'fecha': fecha,
      'total': total,
      'userRef': userRef,
      'completado': completado,
    }.withoutNulls,
  );

  return firestoreData;
}

class PedidosRecordDocumentEquality implements Equality<PedidosRecord> {
  const PedidosRecordDocumentEquality();

  @override
  bool equals(PedidosRecord? e1, PedidosRecord? e2) {
    return e1?.idPedido == e2?.idPedido &&
        e1?.fecha == e2?.fecha &&
        e1?.total == e2?.total &&
        e1?.userRef == e2?.userRef &&
        e1?.completado == e2?.completado;
  }

  @override
  int hash(PedidosRecord? e) => const ListEquality()
      .hash([e?.idPedido, e?.fecha, e?.total, e?.userRef, e?.completado]);

  @override
  bool isValidKey(Object? o) => o is PedidosRecord;
}
