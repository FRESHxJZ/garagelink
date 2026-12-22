import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/components/bottom_nav_child_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chat_page_widget.dart' show ChatPageWidget;
import 'package:flutter/material.dart';

class ChatPageModel extends FlutterFlowModel<ChatPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Cloud Function - sendListingMessage] action in SendButton widget.
  SendListingMessageCloudFunctionCallResponse? cloudFunctionbpr;
  // Model for BottomNavChild component.
  late BottomNavChildModel bottomNavChildModel;

  @override
  void initState(BuildContext context) {
    bottomNavChildModel = createModel(context, () => BottomNavChildModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    bottomNavChildModel.dispose();
  }
}
