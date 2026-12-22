import '/components/text_field6_widget.dart';
import '/components/top_edit_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'edit_profile_widget.dart' show EditProfileWidget;
import 'package:flutter/material.dart';

class EditProfileModel extends FlutterFlowModel<EditProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TopBar.
  late TopEditModel topBarModel;
  bool isDataUploading_uploadDataDmi = false;
  FFUploadedFile uploadedLocalFile_uploadDataDmi =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataDmi = '';

  // Model for Name.
  late TextField6Model nameModel;
  // Model for UserName.
  late TextField6Model userNameModel;
  // Model for TextField.
  late TextField6Model textFieldModel;

  @override
  void initState(BuildContext context) {
    topBarModel = createModel(context, () => TopEditModel());
    nameModel = createModel(context, () => TextField6Model());
    userNameModel = createModel(context, () => TextField6Model());
    textFieldModel = createModel(context, () => TextField6Model());
  }

  @override
  void dispose() {
    topBarModel.dispose();
    nameModel.dispose();
    userNameModel.dispose();
    textFieldModel.dispose();
  }
}
