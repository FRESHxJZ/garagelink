import '/backend/backend.dart';
import '/components/bottom_nav_child_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'sell_page_widget.dart' show SellPageWidget;
import 'package:flutter/material.dart';

class SellPageModel extends FlutterFlowModel<SellPageWidget> {
  ///  Local state fields for this page.

  String selectedMake = '\" \"';

  String selectedModel = '\" \"';

  String selectedYear = '\" \"';

  String selectedEdition = '\" \"';

  String selectedCategory = '\" \"';

  String selectedSubcategory = '\" \"';

  String selectedCondition = '\" \"';

  String manualLocation = '\" \"';

  String selectedRadius = '\" \"';

  String partTitle = '\" \"';

  String partDescription = '\" \"';

  double? partPrice;

  List<String> partImages = [];
  void addToPartImages(String item) => partImages.add(item);
  void removeFromPartImages(String item) => partImages.remove(item);
  void removeAtIndexFromPartImages(int index) => partImages.removeAt(index);
  void insertAtIndexInPartImages(int index, String item) =>
      partImages.insert(index, item);
  void updatePartImagesAtIndex(int index, Function(String) updateFn) =>
      partImages[index] = updateFn(partImages[index]);

  int? partQuantity;

  List<String> subcategoryOptions = [];
  void addToSubcategoryOptions(String item) => subcategoryOptions.add(item);
  void removeFromSubcategoryOptions(String item) =>
      subcategoryOptions.remove(item);
  void removeAtIndexFromSubcategoryOptions(int index) =>
      subcategoryOptions.removeAt(index);
  void insertAtIndexInSubcategoryOptions(int index, String item) =>
      subcategoryOptions.insert(index, item);
  void updateSubcategoryOptionsAtIndex(int index, Function(String) updateFn) =>
      subcategoryOptions[index] = updateFn(subcategoryOptions[index]);

  List<String> partImageUrls = [];
  void addToPartImageUrls(String item) => partImageUrls.add(item);
  void removeFromPartImageUrls(String item) => partImageUrls.remove(item);
  void removeAtIndexFromPartImageUrls(int index) =>
      partImageUrls.removeAt(index);
  void insertAtIndexInPartImageUrls(int index, String item) =>
      partImageUrls.insert(index, item);
  void updatePartImageUrlsAtIndex(int index, Function(String) updateFn) =>
      partImageUrls[index] = updateFn(partImageUrls[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in sellPage widget.
  PartListingsRecord? editingListing;
  // State field(s) for partName widget.
  FocusNode? partNameFocusNode;
  TextEditingController? partNameTextController;
  String? Function(BuildContext, String?)? partNameTextControllerValidator;
  // State field(s) for Description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  // State field(s) for Price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  // State field(s) for Year widget.
  FocusNode? yearFocusNode;
  TextEditingController? yearTextController;
  String? Function(BuildContext, String?)? yearTextControllerValidator;
  // State field(s) for Make widget.
  FocusNode? makeFocusNode;
  TextEditingController? makeTextController;
  String? Function(BuildContext, String?)? makeTextControllerValidator;
  // State field(s) for Model widget.
  FocusNode? modelFocusNode;
  TextEditingController? modelTextController;
  String? Function(BuildContext, String?)? modelTextControllerValidator;
  // State field(s) for Category widget.
  String? categoryValue;
  FormFieldController<String>? categoryValueController;
  // State field(s) for SubCategory widget.
  String? subCategoryValue;
  FormFieldController<String>? subCategoryValueController;
  // State field(s) for Condition widget.
  FormFieldController<List<String>>? conditionValueController;
  String? get conditionValue => conditionValueController?.value?.firstOrNull;
  set conditionValue(String? val) =>
      conditionValueController?.value = val != null ? [val] : [];
  bool isDataUploading_uploadedPartImages = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadedPartImages = [];
  List<String> uploadedFileUrls_uploadedPartImages = [];

  // Stores action output result for [Backend Call - Create Document] action in PostPart widget.
  PartListingsRecord? document;
  // Model for BottomNavChild component.
  late BottomNavChildModel bottomNavChildModel;

  @override
  void initState(BuildContext context) {
    bottomNavChildModel = createModel(context, () => BottomNavChildModel());
  }

  @override
  void dispose() {
    partNameFocusNode?.dispose();
    partNameTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    priceFocusNode?.dispose();
    priceTextController?.dispose();

    yearFocusNode?.dispose();
    yearTextController?.dispose();

    makeFocusNode?.dispose();
    makeTextController?.dispose();

    modelFocusNode?.dispose();
    modelTextController?.dispose();

    bottomNavChildModel.dispose();
  }
}
