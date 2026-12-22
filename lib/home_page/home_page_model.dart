import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/bottom_nav_child_widget.dart';
import '/components/buy_sell_widget.dart';
import '/components/searchbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  String searchQuery = '';

  int? selectedYear;

  String selectedMake = '';

  String selectedModel = '';

  String selectedCategory = 'All categories';

  String selectedSeller = '';

  String selectedSubcategory = '';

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

  String selectedEdition = '';

  String selectedCondition = '';

  String selectedLocation = '';

  dynamic searchResults;

  String? selectedRadius = '25';

  LatLng? currentUserLocation;

  String? manualLocation;

  dynamic request;

  List<dynamic> onlineResults = [];
  void addToOnlineResults(dynamic item) => onlineResults.add(item);
  void removeFromOnlineResults(dynamic item) => onlineResults.remove(item);
  void removeAtIndexFromOnlineResults(int index) =>
      onlineResults.removeAt(index);
  void insertAtIndexInOnlineResults(int index, dynamic item) =>
      onlineResults.insert(index, item);
  void updateOnlineResultsAtIndex(int index, Function(dynamic) updateFn) =>
      onlineResults[index] = updateFn(onlineResults[index]);

  List<PartListingsRecord> garageLinkResults = [];
  void addToGarageLinkResults(PartListingsRecord item) =>
      garageLinkResults.add(item);
  void removeFromGarageLinkResults(PartListingsRecord item) =>
      garageLinkResults.remove(item);
  void removeAtIndexFromGarageLinkResults(int index) =>
      garageLinkResults.removeAt(index);
  void insertAtIndexInGarageLinkResults(int index, PartListingsRecord item) =>
      garageLinkResults.insert(index, item);
  void updateGarageLinkResultsAtIndex(
          int index, Function(PartListingsRecord) updateFn) =>
      garageLinkResults[index] = updateFn(garageLinkResults[index]);

  List<SearchResultItemStruct> combinedSearchResults = [];
  void addToCombinedSearchResults(SearchResultItemStruct item) =>
      combinedSearchResults.add(item);
  void removeFromCombinedSearchResults(SearchResultItemStruct item) =>
      combinedSearchResults.remove(item);
  void removeAtIndexFromCombinedSearchResults(int index) =>
      combinedSearchResults.removeAt(index);
  void insertAtIndexInCombinedSearchResults(
          int index, SearchResultItemStruct item) =>
      combinedSearchResults.insert(index, item);
  void updateCombinedSearchResultsAtIndex(
          int index, Function(SearchResultItemStruct) updateFn) =>
      combinedSearchResults[index] = updateFn(combinedSearchResults[index]);

  ///  State fields for stateful widgets in this page.

  // Model for Buy-Sell component.
  late BuySellModel buySellModel;
  // Model for TextField.
  late SearchbarModel textFieldModel;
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
  // State field(s) for Condition widget.
  FormFieldController<List<String>>? conditionValueController;
  String? get conditionValue => conditionValueController?.value?.firstOrNull;
  set conditionValue(String? val) =>
      conditionValueController?.value = val != null ? [val] : [];
  // State field(s) for Category widget.
  String? categoryValue;
  FormFieldController<String>? categoryValueController;
  // State field(s) for SubCategory widget.
  String? subCategoryValue;
  FormFieldController<String>? subCategoryValueController;
  // State field(s) for seller widget.
  FormFieldController<List<String>>? sellerValueController;
  String? get sellerValue => sellerValueController?.value?.firstOrNull;
  set sellerValue(String? val) =>
      sellerValueController?.value = val != null ? [val] : [];
  // State field(s) for SearchRadius widget.
  int? searchRadiusValue;
  FormFieldController<int>? searchRadiusValueController;
  // State field(s) for manualLocation widget.
  FocusNode? manualLocationFocusNode;
  TextEditingController? manualLocationTextController;
  String? Function(BuildContext, String?)?
      manualLocationTextControllerValidator;
  // Stores action output result for [Backend Call - API (SearchAutomotiveParts)] action in searchbutton widget.
  ApiCallResponse? apiResultkfz;
  // Stores action output result for [Backend Call - API (SearchAutomotiveParts)] action in searchbutton widget.
  ApiCallResponse? apiResultg1k;
  // Stores action output result for [Firestore Query - Query a collection] action in searchbutton widget.
  List<PartListingsRecord>? garageLinkQuery;
  // Model for BottomNavChild component.
  late BottomNavChildModel bottomNavChildModel;

  @override
  void initState(BuildContext context) {
    buySellModel = createModel(context, () => BuySellModel());
    textFieldModel = createModel(context, () => SearchbarModel());
    bottomNavChildModel = createModel(context, () => BottomNavChildModel());
  }

  @override
  void dispose() {
    buySellModel.dispose();
    textFieldModel.dispose();
    yearFocusNode?.dispose();
    yearTextController?.dispose();

    makeFocusNode?.dispose();
    makeTextController?.dispose();

    modelFocusNode?.dispose();
    modelTextController?.dispose();

    manualLocationFocusNode?.dispose();
    manualLocationTextController?.dispose();

    bottomNavChildModel.dispose();
  }
}
