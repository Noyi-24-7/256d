import '/flutter_flow/flutter_flow_util.dart';
import 'shell_widget.dart' show ShellWidget;
import 'package:flutter/material.dart';

class ShellModel extends FlutterFlowModel<ShellWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for UPI_ID_TF widget.
  FocusNode? upiIdTfFocusNode;
  TextEditingController? upiIdTfTextController;
  String? Function(BuildContext, String?)? upiIdTfTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    upiIdTfFocusNode?.dispose();
    upiIdTfTextController?.dispose();
  }
}
