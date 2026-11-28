import '/components/bottom_nav_child_widget.dart';
import '/components/chat_top_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chat_page_widget.dart' show ChatPageWidget;
import 'package:flutter/material.dart';

class ChatPageModel extends FlutterFlowModel<ChatPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ChatTop component.
  late ChatTopModel chatTopModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for BottomNavChild component.
  late BottomNavChildModel bottomNavChildModel;

  @override
  void initState(BuildContext context) {
    chatTopModel = createModel(context, () => ChatTopModel());
    bottomNavChildModel = createModel(context, () => BottomNavChildModel());
  }

  @override
  void dispose() {
    chatTopModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    bottomNavChildModel.dispose();
  }
}
