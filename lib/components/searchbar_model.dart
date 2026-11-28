import '/flutter_flow/flutter_flow_util.dart';
import 'searchbar_widget.dart' show SearchbarWidget;
import 'package:flutter/material.dart';

class SearchbarModel extends FlutterFlowModel<SearchbarWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Input widget.
  FocusNode? inputFocusNode;
  TextEditingController? inputTextController;
  String? Function(BuildContext, String?)? inputTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    inputFocusNode?.dispose();
    inputTextController?.dispose();
  }
}
