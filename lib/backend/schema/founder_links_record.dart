import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FounderLinksRecord extends FirestoreRecord {
  FounderLinksRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "calendly_url" field.
  String? _calendlyUrl;
  String get calendlyUrl => _calendlyUrl ?? '';
  bool hasCalendlyUrl() => _calendlyUrl != null;

  // "founder_name" field.
  String? _founderName;
  String get founderName => _founderName ?? '';
  bool hasFounderName() => _founderName != null;

  // "updated_at" field.
  DateTime? _updatedAt;
  DateTime? get updatedAt => _updatedAt;
  bool hasUpdatedAt() => _updatedAt != null;

  void _initializeFields() {
    _calendlyUrl = snapshotData['calendly_url'] as String?;
    _founderName = snapshotData['founder_name'] as String?;
    _updatedAt = snapshotData['updated_at'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('founder_links');

  static Stream<FounderLinksRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FounderLinksRecord.fromSnapshot(s));

  static Future<FounderLinksRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FounderLinksRecord.fromSnapshot(s));

  static FounderLinksRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FounderLinksRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FounderLinksRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FounderLinksRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FounderLinksRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FounderLinksRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createFounderLinksRecordData({
  String? calendlyUrl,
  String? founderName,
  DateTime? updatedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'calendly_url': calendlyUrl,
      'founder_name': founderName,
      'updated_at': updatedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class FounderLinksRecordDocumentEquality
    implements Equality<FounderLinksRecord> {
  const FounderLinksRecordDocumentEquality();

  @override
  bool equals(FounderLinksRecord? e1, FounderLinksRecord? e2) {
    return e1?.calendlyUrl == e2?.calendlyUrl &&
        e1?.founderName == e2?.founderName &&
        e1?.updatedAt == e2?.updatedAt;
  }

  @override
  int hash(FounderLinksRecord? e) =>
      const ListEquality().hash([e?.calendlyUrl, e?.founderName, e?.updatedAt]);

  @override
  bool isValidKey(Object? o) => o is FounderLinksRecord;
}
