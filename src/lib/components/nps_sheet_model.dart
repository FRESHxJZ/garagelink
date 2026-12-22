import '/components/button9_widget.dart';
import '/components/text_field7_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'nps_sheet_widget.dart' show NpsSheetWidget;
import 'package:flutter/material.dart';

class NpsSheetModel extends FlutterFlowModel<NpsSheetWidget> {
  ///  Local state fields for this component.

  int? selectedScore;

  ///  State fields for stateful widgets in this component.

  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Model for TextField.
  late TextField7Model textFieldModel;
  // Model for Button.
  late Button9Model buttonModel1;
  // Model for Button.
  late Button9Model buttonModel2;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextField7Model());
    buttonModel1 = createModel(context, () => Button9Model());
    buttonModel2 = createModel(context, () => Button9Model());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
