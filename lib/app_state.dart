import 'package:flutter/material.dart';
import '/backend/backend.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _selectedMarca = '';
  String get selectedMarca => _selectedMarca;
  set selectedMarca(String value) {
    _selectedMarca = value;
  }

  String _selectedModelo = '';
  String get selectedModelo => _selectedModelo;
  set selectedModelo(String value) {
    _selectedModelo = value;
  }

  String _selectedAnio = '';
  String get selectedAnio => _selectedAnio;
  set selectedAnio(String value) {
    _selectedAnio = value;
  }

  String _selectedCategoria = '';
  String get selectedCategoria => _selectedCategoria;
  set selectedCategoria(String value) {
    _selectedCategoria = value;
  }

  bool _buscador = false;
  bool get buscador => _buscador;
  set buscador(bool value) {
    _buscador = value;
  }

  int _cantLocal = 0;
  int get cantLocal => _cantLocal;
  set cantLocal(int value) {
    _cantLocal = value;
  }

  double _precioLocal = 0.0;
  double get precioLocal => _precioLocal;
  set precioLocal(double value) {
    _precioLocal = value;
  }

  List<PartsStruct> _listPedido = [];
  List<PartsStruct> get listPedido => _listPedido;
  set listPedido(List<PartsStruct> value) {
    _listPedido = value;
  }

  void addToListPedido(PartsStruct value) {
    listPedido.add(value);
  }

  void removeFromListPedido(PartsStruct value) {
    listPedido.remove(value);
  }

  void removeAtIndexFromListPedido(int index) {
    listPedido.removeAt(index);
  }

  void updateListPedidoAtIndex(
    int index,
    PartsStruct Function(PartsStruct) updateFn,
  ) {
    listPedido[index] = updateFn(_listPedido[index]);
  }

  void insertAtIndexInListPedido(int index, PartsStruct value) {
    listPedido.insert(index, value);
  }

  double _subTotal = 0.0;
  double get subTotal => _subTotal;
  set subTotal(double value) {
    _subTotal = value;
  }

  DocumentReference? _selectCategoryRef;
  DocumentReference? get selectCategoryRef => _selectCategoryRef;
  set selectCategoryRef(DocumentReference? value) {
    _selectCategoryRef = value;
  }

  /// Permite buscar  repuestos en la pagina catalogo de repuestos
  bool _Buscar = false;
  bool get Buscar => _Buscar;
  set Buscar(bool value) {
    _Buscar = value;
  }
}
