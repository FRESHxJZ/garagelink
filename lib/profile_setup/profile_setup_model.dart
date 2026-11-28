import '/components/text_field6_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_setup_widget.dart' show ProfileSetupWidget;
import 'package:flutter/material.dart';

class ProfileSetupModel extends FlutterFlowModel<ProfileSetupWidget> {
  ///  Local state fields for this page.

  String installId = 'loading...';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getInstallationId] action in ProfileSetup widget.
  String? idResult;
  bool isDataUploading_uploadData6tc = false;
  FFUploadedFile uploadedLocalFile_uploadData6tc =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData6tc = '';

  // Model for Name.
  late TextField6Model nameModel;
  // Model for UserName.
  late TextField6Model userNameModel;
  // Model for Car.
  late TextField6Model carModel;

  @override
  void initState(BuildContext context) {
    nameModel = createModel(context, () => TextField6Model());
    userNameModel = createModel(context, () => TextField6Model());
    carModel = createModel(context, () => TextField6Model());
  }

  @override
  void dispose() {
    nameModel.dispose();
    userNameModel.dispose();
    carModel.dispose();
  }
}
