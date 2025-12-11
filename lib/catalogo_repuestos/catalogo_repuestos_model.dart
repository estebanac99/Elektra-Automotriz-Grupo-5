import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'catalogo_repuestos_widget.dart' show CatalogoRepuestosWidget;
import 'package:flutter/material.dart';

class CatalogoRepuestosModel extends FlutterFlowModel<CatalogoRepuestosWidget> {
  ///  Local state fields for this page.

  bool searchActive = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<PartsRecord> simpleSearchResults1 = [];
  List<PartsRecord> simpleSearchResults2 = [];
  // State field(s) for marca widget.
  String? marcaValue;
  FormFieldController<String>? marcaValueController;
  // State field(s) for modelo widget.
  String? modeloValue;
  FormFieldController<String>? modeloValueController;
  // State field(s) for anio widget.
  String? anioValue;
  FormFieldController<String>? anioValueController;
  // State field(s) for motor widget.
  String? motorValue;
  FormFieldController<String>? motorValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
