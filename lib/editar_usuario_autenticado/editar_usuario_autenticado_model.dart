import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'editar_usuario_autenticado_widget.dart'
    show EditarUsuarioAutenticadoWidget;
import 'package:flutter/material.dart';

class EditarUsuarioAutenticadoModel
    extends FlutterFlowModel<EditarUsuarioAutenticadoWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_uploadDataUsuauten = false;
  FFUploadedFile uploadedLocalFile_uploadDataUsuauten =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataUsuauten = '';

  // State field(s) for txtNombre widget.
  FocusNode? txtNombreFocusNode;
  TextEditingController? txtNombreTextController;
  String? Function(BuildContext, String?)? txtNombreTextControllerValidator;
  // State field(s) for txtCorreo widget.
  FocusNode? txtCorreoFocusNode;
  TextEditingController? txtCorreoTextController;
  String? Function(BuildContext, String?)? txtCorreoTextControllerValidator;
  // State field(s) for txtNumero widget.
  FocusNode? txtNumeroFocusNode;
  TextEditingController? txtNumeroTextController;
  String? Function(BuildContext, String?)? txtNumeroTextControllerValidator;
  // State field(s) for txtDirecccion widget.
  FocusNode? txtDirecccionFocusNode;
  TextEditingController? txtDirecccionTextController;
  String? Function(BuildContext, String?)? txtDirecccionTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNombreFocusNode?.dispose();
    txtNombreTextController?.dispose();

    txtCorreoFocusNode?.dispose();
    txtCorreoTextController?.dispose();

    txtNumeroFocusNode?.dispose();
    txtNumeroTextController?.dispose();

    txtDirecccionFocusNode?.dispose();
    txtDirecccionTextController?.dispose();
  }
}
