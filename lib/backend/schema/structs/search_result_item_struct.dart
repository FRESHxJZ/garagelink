// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SearchResultItemStruct extends FFFirebaseStruct {
  SearchResultItemStruct({
    String? source,
    String? title,
    String? price,
    String? conditionStatus,
    String? imageUrl,
    String? sourceUrl,
    String? sellerId,
    String? listingId,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _source = source,
        _title = title,
        _price = price,
        _conditionStatus = conditionStatus,
        _imageUrl = imageUrl,
        _sourceUrl = sourceUrl,
        _sellerId = sellerId,
        _listingId = listingId,
        super(firestoreUtilData);

  // "source" field.
  String? _source;
  String get source => _source ?? '';
  set source(String? val) => _source = val;

  bool hasSource() => _source != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "price" field.
  String? _price;
  String get price => _price ?? '';
  set price(String? val) => _price = val;

  bool hasPrice() => _price != null;

  // "conditionStatus" field.
  String? _conditionStatus;
  String get conditionStatus => _conditionStatus ?? '';
  set conditionStatus(String? val) => _conditionStatus = val;

  bool hasConditionStatus() => _conditionStatus != null;

  // "imageUrl" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  set imageUrl(String? val) => _imageUrl = val;

  bool hasImageUrl() => _imageUrl != null;

  // "sourceUrl" field.
  String? _sourceUrl;
  String get sourceUrl => _sourceUrl ?? '';
  set sourceUrl(String? val) => _sourceUrl = val;

  bool hasSourceUrl() => _sourceUrl != null;

  // "sellerId" field.
  String? _sellerId;
  String get sellerId => _sellerId ?? '';
  set sellerId(String? val) => _sellerId = val;

  bool hasSellerId() => _sellerId != null;

  // "listingId" field.
  String? _listingId;
  String get listingId => _listingId ?? '';
  set listingId(String? val) => _listingId = val;

  bool hasListingId() => _listingId != null;

  static SearchResultItemStruct fromMap(Map<String, dynamic> data) =>
      SearchResultItemStruct(
        source: data['source'] as String?,
        title: data['title'] as String?,
        price: data['price'] as String?,
        conditionStatus: data['conditionStatus'] as String?,
        imageUrl: data['imageUrl'] as String?,
        sourceUrl: data['sourceUrl'] as String?,
        sellerId: data['sellerId'] as String?,
        listingId: data['listingId'] as String?,
      );

  static SearchResultItemStruct? maybeFromMap(dynamic data) => data is Map
      ? SearchResultItemStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'source': _source,
        'title': _title,
        'price': _price,
        'conditionStatus': _conditionStatus,
        'imageUrl': _imageUrl,
        'sourceUrl': _sourceUrl,
        'sellerId': _sellerId,
        'listingId': _listingId,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'source': serializeParam(
          _source,
          ParamType.String,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'price': serializeParam(
          _price,
          ParamType.String,
        ),
        'conditionStatus': serializeParam(
          _conditionStatus,
          ParamType.String,
        ),
        'imageUrl': serializeParam(
          _imageUrl,
          ParamType.String,
        ),
        'sourceUrl': serializeParam(
          _sourceUrl,
          ParamType.String,
        ),
        'sellerId': serializeParam(
          _sellerId,
          ParamType.String,
        ),
        'listingId': serializeParam(
          _listingId,
          ParamType.String,
        ),
      }.withoutNulls;

  static SearchResultItemStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      SearchResultItemStruct(
        source: deserializeParam(
          data['source'],
          ParamType.String,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.String,
          false,
        ),
        conditionStatus: deserializeParam(
          data['conditionStatus'],
          ParamType.String,
          false,
        ),
        imageUrl: deserializeParam(
          data['imageUrl'],
          ParamType.String,
          false,
        ),
        sourceUrl: deserializeParam(
          data['sourceUrl'],
          ParamType.String,
          false,
        ),
        sellerId: deserializeParam(
          data['sellerId'],
          ParamType.String,
          false,
        ),
        listingId: deserializeParam(
          data['listingId'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SearchResultItemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SearchResultItemStruct &&
        source == other.source &&
        title == other.title &&
        price == other.price &&
        conditionStatus == other.conditionStatus &&
        imageUrl == other.imageUrl &&
        sourceUrl == other.sourceUrl &&
        sellerId == other.sellerId &&
        listingId == other.listingId;
  }

  @override
  int get hashCode => const ListEquality().hash([
        source,
        title,
        price,
        conditionStatus,
        imageUrl,
        sourceUrl,
        sellerId,
        listingId
      ]);
}

SearchResultItemStruct createSearchResultItemStruct({
  String? source,
  String? title,
  String? price,
  String? conditionStatus,
  String? imageUrl,
  String? sourceUrl,
  String? sellerId,
  String? listingId,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SearchResultItemStruct(
      source: source,
      title: title,
      price: price,
      conditionStatus: conditionStatus,
      imageUrl: imageUrl,
      sourceUrl: sourceUrl,
      sellerId: sellerId,
      listingId: listingId,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SearchResultItemStruct? updateSearchResultItemStruct(
  SearchResultItemStruct? searchResultItem, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    searchResultItem
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSearchResultItemStructData(
  Map<String, dynamic> firestoreData,
  SearchResultItemStruct? searchResultItem,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (searchResultItem == null) {
    return;
  }
  if (searchResultItem.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && searchResultItem.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final searchResultItemData =
      getSearchResultItemFirestoreData(searchResultItem, forFieldValue);
  final nestedData =
      searchResultItemData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = searchResultItem.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSearchResultItemFirestoreData(
  SearchResultItemStruct? searchResultItem, [
  bool forFieldValue = false,
]) {
  if (searchResultItem == null) {
    return {};
  }
  final firestoreData = mapToFirestore(searchResultItem.toMap());

  // Add any Firestore field values
  mapToFirestore(searchResultItem.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSearchResultItemListFirestoreData(
  List<SearchResultItemStruct>? searchResultItems,
) =>
    searchResultItems
        ?.map((e) => getSearchResultItemFirestoreData(e, true))
        .toList() ??
    [];
