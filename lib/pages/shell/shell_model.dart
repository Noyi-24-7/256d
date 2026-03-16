import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'shell_widget.dart' show ShellWidget;
import 'package:flutter/material.dart';

class ShellModel extends FlutterFlowModel<ShellWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for UPI_ID_TF widget.
  FocusNode? upiIdTfFocusNode;
  TextEditingController? upiIdTfTextController;
  String? Function(BuildContext, String?)? upiIdTfTextControllerValidator;
  // State field(s) for Enter_Amount_TF widget.
  FocusNode? enterAmountTFFocusNode1;
  TextEditingController? enterAmountTFTextController1;
  String? Function(BuildContext, String?)?
      enterAmountTFTextController1Validator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // State field(s) for Enter_Amount_TF widget.
  FocusNode? enterAmountTFFocusNode2;
  TextEditingController? enterAmountTFTextController2;
  String? Function(BuildContext, String?)?
      enterAmountTFTextController2Validator;
  // State field(s) for Timer widget.
  final timerInitialTimeMs = 120000;
  int timerMilliseconds = 120000;
  String timerValue = StopWatchTimer.getDisplayTime(
    120000,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    upiIdTfFocusNode?.dispose();
    upiIdTfTextController?.dispose();

    enterAmountTFFocusNode1?.dispose();
    enterAmountTFTextController1?.dispose();

    enterAmountTFFocusNode2?.dispose();
    enterAmountTFTextController2?.dispose();

    timerController.dispose();
  }
}
