import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PartListingsRecord extends FirestoreRecord {
  PartListingsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "partName" field.
  String? _partName;
  String get partName => _partName ?? '';
  bool hasPartName() => _partName != null;

  // "partDescription" field.
  String? _partDescription;
  String get partDescription => _partDescription ?? '';
  bool hasPartDescription() => _partDescription != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "year" field.
  int? _year;
  int get year => _year ?? 0;
  bool hasYear() => _year != null;

  // "make" field.
  String? _make;
  String get make => _make ?? '';
  bool hasMake() => _make != null;

  // "model" field.
  String? _model;
  String get model => _model ?? '';
  bool hasModel() => _model != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "subcategory" field.
  String? _subcategory;
  String get subcategory => _subcategory ?? '';
  bool hasSubcategory() => _subcategory != null;

  // "imageUrls" field.
  List<String>? _imageUrls;
  List<String> get imageUrls => _imageUrls ?? const [];
  bool hasImageUrls() => _imageUrls != null;

  // "sellerId" field.
  String? _sellerId;
  String get sellerId => _sellerId ?? '';
  bool hasSellerId() => _sellerId != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "condition" field.
  String? _condition;
  String get condition => _condition ?? '';
  bool hasCondition() => _condition != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  void _initializeFields() {
    _partName = snapshotData['partName'] as String?;
    _partDescription = snapshotData['partDescription'] as String?;
    _price = castToType<double>(snapshotData['price']);
    _year = castToType<int>(snapshotData['year']);
    _make = snapshotData['make'] as String?;
    _model = snapshotData['model'] as String?;
    _category = snapshotData['category'] as String?;
    _subcategory = snapshotData['subcategory'] as String?;
    _imageUrls = getDataList(snapshotData['imageUrls']);
    _sellerId = snapshotData['sellerId'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _condition = snapshotData['condition'] as String?;
    _status = snapshotData['status'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('partListings');

  static Stream<PartListingsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PartListingsRecord.fromSnapshot(s));

  static Future<PartListingsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PartListingsRecord.fromSnapshot(s));

  static PartListingsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PartListingsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PartListingsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PartListingsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PartListingsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PartListingsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPartListingsRecordData({
  String? partName,
  String? partDescription,
  double? price,
  int? year,
  String? make,
  String? model,
  String? category,
  String? subcategory,
  String? sellerId,
  DateTime? createdAt,
  String? condition,
  String? status,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'partName': partName,
      'partDescription': partDescription,
      'price': price,
      'year': year,
      'make': make,
      'model': model,
      'category': category,
      'subcategory': subcategory,
      'sellerId': sellerId,
      'createdAt': createdAt,
      'condition': condition,
      'status': status,
    }.withoutNulls,
  );

  return firestoreData;
}

class PartListingsRecordDocumentEquality
    implements Equality<PartListingsRecord> {
  const PartListingsRecordDocumentEquality();

  @override
  bool equals(PartListingsRecord? e1, PartListingsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.partName == e2?.partName &&
        e1?.partDescription == e2?.partDescription &&
        e1?.price == e2?.price &&
        e1?.year == e2?.year &&
        e1?.make == e2?.make &&
        e1?.model == e2?.model &&
        e1?.category == e2?.category &&
        e1?.subcategory == e2?.subcategory &&
        listEquality.equals(e1?.imageUrls, e2?.imageUrls) &&
        e1?.sellerId == e2?.sellerId &&
        e1?.createdAt == e2?.createdAt &&
        e1?.condition == e2?.condition &&
        e1?.status == e2?.status;
  }

  @override
  int hash(PartListingsRecord? e) => const ListEquality().hash([
        e?.partName,
        e?.partDescription,
        e?.price,
        e?.year,
        e?.make,
        e?.model,
        e?.category,
        e?.subcategory,
        const ListEquality().hash(e?.imageUrls),
        e?.sellerId,
        e?.createdAt,
        e?.condition,
        e?.status
      ]);

  @override
  bool isValidKey(Object? o) => o is PartListingsRecord;
}
