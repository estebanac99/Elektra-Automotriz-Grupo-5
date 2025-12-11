import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ListPedidosRecord extends FirestoreRecord {
  ListPedidosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "total" field.
  double? _total;
  double get total => _total ?? 0.0;
  bool hasTotal() => _total != null;

  // "list" field.
  PartsStruct? _list;
  PartsStruct get list => _list ?? PartsStruct();
  bool hasList() => _list != null;

  // "completado" field.
  bool? _completado;
  bool get completado => _completado ?? false;
  bool hasCompletado() => _completado != null;

  void _initializeFields() {
    _user = snapshotData['user'] as DocumentReference?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _total = castToType<double>(snapshotData['total']);
    _list = snapshotData['list'] is PartsStruct
        ? snapshotData['list']
        : PartsStruct.maybeFromMap(snapshotData['list']);
    _completado = snapshotData['completado'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('list_pedidos');

  static Stream<ListPedidosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ListPedidosRecord.fromSnapshot(s));

  static Future<ListPedidosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ListPedidosRecord.fromSnapshot(s));

  static ListPedidosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ListPedidosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ListPedidosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ListPedidosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ListPedidosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ListPedidosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createListPedidosRecordData({
  DocumentReference? user,
  DateTime? fecha,
  double? total,
  PartsStruct? list,
  bool? completado,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user': user,
      'fecha': fecha,
      'total': total,
      'list': PartsStruct().toMap(),
      'completado': completado,
    }.withoutNulls,
  );

  // Handle nested data for "list" field.
  addPartsStructData(firestoreData, list, 'list');

  return firestoreData;
}

class ListPedidosRecordDocumentEquality implements Equality<ListPedidosRecord> {
  const ListPedidosRecordDocumentEquality();

  @override
  bool equals(ListPedidosRecord? e1, ListPedidosRecord? e2) {
    return e1?.user == e2?.user &&
        e1?.fecha == e2?.fecha &&
        e1?.total == e2?.total &&
        e1?.list == e2?.list &&
        e1?.completado == e2?.completado;
  }

  @override
  int hash(ListPedidosRecord? e) => const ListEquality()
      .hash([e?.user, e?.fecha, e?.total, e?.list, e?.completado]);

  @override
  bool isValidKey(Object? o) => o is ListPedidosRecord;
}
