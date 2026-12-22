import '/components/bottom_nav_child_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'messages_page_widget.dart' show MessagesPageWidget;
import 'package:flutter/material.dart';

class MessagesPageModel extends FlutterFlowModel<MessagesPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for BottomNavChild component.
  late BottomNavChildModel bottomNavChildModel;

  @override
  void initState(BuildContext context) {
    bottomNavChildModel = createModel(context, () => BottomNavChildModel());
  }

  @override
  void dispose() {
    bottomNavChildModel.dispose();
  }
}
