import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'editar_repuesto_widget.dart' show EditarRepuestoWidget;
import 'package:flutter/material.dart';

class EditarRepuestoModel extends FlutterFlowModel<EditarRepuestoWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataMwg = false;
  FFUploadedFile uploadedLocalFile_uploadDataMwg =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataMwg = '';

  // State field(s) for txtNombre widget.
  FocusNode? txtNombreFocusNode;
  TextEditingController? txtNombreTextController;
  String? Function(BuildContext, String?)? txtNombreTextControllerValidator;
  // State field(s) for txtModelo widget.
  FocusNode? txtModeloFocusNode;
  TextEditingController? txtModeloTextController;
  String? Function(BuildContext, String?)? txtModeloTextControllerValidator;
  // State field(s) for txtMarca widget.
  FocusNode? txtMarcaFocusNode;
  TextEditingController? txtMarcaTextController;
  String? Function(BuildContext, String?)? txtMarcaTextControllerValidator;
  // State field(s) for txtAnio widget.
  FocusNode? txtAnioFocusNode;
  TextEditingController? txtAnioTextController;
  String? Function(BuildContext, String?)? txtAnioTextControllerValidator;
  // State field(s) for txtPrecio widget.
  FocusNode? txtPrecioFocusNode;
  TextEditingController? txtPrecioTextController;
  String? Function(BuildContext, String?)? txtPrecioTextControllerValidator;
  // State field(s) for txtStock widget.
  FocusNode? txtStockFocusNode;
  TextEditingController? txtStockTextController;
  String? Function(BuildContext, String?)? txtStockTextControllerValidator;
  // State field(s) for txtMotor widget.
  FocusNode? txtMotorFocusNode;
  TextEditingController? txtMotorTextController;
  String? Function(BuildContext, String?)? txtMotorTextControllerValidator;
  // State field(s) for txtDescripcion widget.
  FocusNode? txtDescripcionFocusNode;
  TextEditingController? txtDescripcionTextController;
  String? Function(BuildContext, String?)?
      txtDescripcionTextControllerValidator;
  // State field(s) for seleccionCategoria widget.
  String? seleccionCategoriaValue;
  FormFieldController<String>? seleccionCategoriaValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNombreFocusNode?.dispose();
    txtNombreTextController?.dispose();

    txtModeloFocusNode?.dispose();
    txtModeloTextController?.dispose();

    txtMarcaFocusNode?.dispose();
    txtMarcaTextController?.dispose();

    txtAnioFocusNode?.dispose();
    txtAnioTextController?.dispose();

    txtPrecioFocusNode?.dispose();
    txtPrecioTextController?.dispose();

    txtStockFocusNode?.dispose();
    txtStockTextController?.dispose();

    txtMotorFocusNode?.dispose();
    txtMotorTextController?.dispose();

    txtDescripcionFocusNode?.dispose();
    txtDescripcionTextController?.dispose();
  }
}
