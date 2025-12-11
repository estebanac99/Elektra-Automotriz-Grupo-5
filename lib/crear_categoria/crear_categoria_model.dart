import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'crear_categoria_widget.dart' show CrearCategoriaWidget;
import 'package:flutter/material.dart';

class CrearCategoriaModel extends FlutterFlowModel<CrearCategoriaWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadIMGCategoria6 = false;
  FFUploadedFile uploadedLocalFile_uploadIMGCategoria6 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadIMGCategoria6 = '';

  // State field(s) for txtNombre widget.
  FocusNode? txtNombreFocusNode;
  TextEditingController? txtNombreTextController;
  String? Function(BuildContext, String?)? txtNombreTextControllerValidator;
  // State field(s) for txtDescripcion widget.
  FocusNode? txtDescripcionFocusNode;
  TextEditingController? txtDescripcionTextController;
  String? Function(BuildContext, String?)?
      txtDescripcionTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNombreFocusNode?.dispose();
    txtNombreTextController?.dispose();

    txtDescripcionFocusNode?.dispose();
    txtDescripcionTextController?.dispose();
  }
}
