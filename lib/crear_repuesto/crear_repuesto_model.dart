import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'crear_repuesto_widget.dart' show CrearRepuestoWidget;
import 'package:flutter/material.dart';

class CrearRepuestoModel extends FlutterFlowModel<CrearRepuestoWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadIMGCategoria = false;
  FFUploadedFile uploadedLocalFile_uploadIMGCategoria =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadIMGCategoria = '';

  // State field(s) for txtNombre widget.
  FocusNode? txtNombreFocusNode;
  TextEditingController? txtNombreTextController;
  String? Function(BuildContext, String?)? txtNombreTextControllerValidator;
  // State field(s) for txtDescripcion widget.
  FocusNode? txtDescripcionFocusNode1;
  TextEditingController? txtDescripcionTextController1;
  String? Function(BuildContext, String?)?
      txtDescripcionTextController1Validator;
  // State field(s) for txtDescripcion widget.
  FocusNode? txtDescripcionFocusNode2;
  TextEditingController? txtDescripcionTextController2;
  String? Function(BuildContext, String?)?
      txtDescripcionTextController2Validator;
  // State field(s) for txtDescripcion widget.
  FocusNode? txtDescripcionFocusNode3;
  TextEditingController? txtDescripcionTextController3;
  String? Function(BuildContext, String?)?
      txtDescripcionTextController3Validator;
  // State field(s) for txtDescripcion widget.
  FocusNode? txtDescripcionFocusNode4;
  TextEditingController? txtDescripcionTextController4;
  String? Function(BuildContext, String?)?
      txtDescripcionTextController4Validator;
  // State field(s) for txtDescripcion widget.
  FocusNode? txtDescripcionFocusNode5;
  TextEditingController? txtDescripcionTextController5;
  String? Function(BuildContext, String?)?
      txtDescripcionTextController5Validator;
  // State field(s) for txtDescripcion widget.
  FocusNode? txtDescripcionFocusNode6;
  TextEditingController? txtDescripcionTextController6;
  String? Function(BuildContext, String?)?
      txtDescripcionTextController6Validator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for txtDescripcion widget.
  FocusNode? txtDescripcionFocusNode7;
  TextEditingController? txtDescripcionTextController7;
  String? Function(BuildContext, String?)?
      txtDescripcionTextController7Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNombreFocusNode?.dispose();
    txtNombreTextController?.dispose();

    txtDescripcionFocusNode1?.dispose();
    txtDescripcionTextController1?.dispose();

    txtDescripcionFocusNode2?.dispose();
    txtDescripcionTextController2?.dispose();

    txtDescripcionFocusNode3?.dispose();
    txtDescripcionTextController3?.dispose();

    txtDescripcionFocusNode4?.dispose();
    txtDescripcionTextController4?.dispose();

    txtDescripcionFocusNode5?.dispose();
    txtDescripcionTextController5?.dispose();

    txtDescripcionFocusNode6?.dispose();
    txtDescripcionTextController6?.dispose();

    txtDescripcionFocusNode7?.dispose();
    txtDescripcionTextController7?.dispose();
  }
}
