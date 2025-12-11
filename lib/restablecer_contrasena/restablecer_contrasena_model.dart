import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'restablecer_contrasena_widget.dart' show RestablecerContrasenaWidget;
import 'package:flutter/material.dart';

class RestablecerContrasenaModel
    extends FlutterFlowModel<RestablecerContrasenaWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailFocusNode?.dispose();
    emailTextController?.dispose();
  }
}
