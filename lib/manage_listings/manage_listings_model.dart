import '/components/bottom_nav_child_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'manage_listings_widget.dart' show ManageListingsWidget;
import 'package:flutter/material.dart';

class ManageListingsModel extends FlutterFlowModel<ManageListingsWidget> {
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
