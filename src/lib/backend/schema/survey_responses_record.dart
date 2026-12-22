import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SurveyResponsesRecord extends FirestoreRecord {
  SurveyResponsesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "score" field.
  int? _score;
  int get score => _score ?? 0;
  bool hasScore() => _score != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "trigger" field.
  String? _trigger;
  String get trigger => _trigger ?? '';
  bool hasTrigger() => _trigger != null;

  void _initializeFields() {
    _user = snapshotData['user'] as DocumentReference?;
    _type = snapshotData['type'] as String?;
    _score = castToType<int>(snapshotData['score']);
    _category = snapshotData['category'] as String?;
    _comment = snapshotData['comment'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _trigger = snapshotData['trigger'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('survey_responses');

  static Stream<SurveyResponsesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SurveyResponsesRecord.fromSnapshot(s));

  static Future<SurveyResponsesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SurveyResponsesRecord.fromSnapshot(s));

  static SurveyResponsesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SurveyResponsesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SurveyResponsesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SurveyResponsesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SurveyResponsesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SurveyResponsesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createSurveyResponsesRecordData({
  DocumentReference? user,
  String? type,
  int? score,
  String? category,
  String? comment,
  DateTime? createdAt,
  String? trigger,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user': user,
      'type': type,
      'score': score,
      'category': category,
      'comment': comment,
      'created_at': createdAt,
      'trigger': trigger,
    }.withoutNulls,
  );

  return firestoreData;
}

class SurveyResponsesRecordDocumentEquality
    implements Equality<SurveyResponsesRecord> {
  const SurveyResponsesRecordDocumentEquality();

  @override
  bool equals(SurveyResponsesRecord? e1, SurveyResponsesRecord? e2) {
    return e1?.user == e2?.user &&
        e1?.type == e2?.type &&
        e1?.score == e2?.score &&
        e1?.category == e2?.category &&
        e1?.comment == e2?.comment &&
        e1?.createdAt == e2?.createdAt &&
        e1?.trigger == e2?.trigger;
  }

  @override
  int hash(SurveyResponsesRecord? e) => const ListEquality().hash([
        e?.user,
        e?.type,
        e?.score,
        e?.category,
        e?.comment,
        e?.createdAt,
        e?.trigger
      ]);

  @override
  bool isValidKey(Object? o) => o is SurveyResponsesRecord;
}
