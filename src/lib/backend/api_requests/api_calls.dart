import 'dart:convert';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class SearchAutomotivePartsCall {
  static Future<ApiCallResponse> call({
    String? part = '',
    String? year = '',
    String? make = '',
    String? model = '',
    String? category = '',
    String? subcategory = '',
    String? condition = '',
    String? location = '',
    int? radiusMiles,
    double? latitude,
    double? longitude,
    String? authToken = '',
  }) async {
    final ffApiRequestBody = '''
{
  "data": {
    "includeNearbyCards": true,
    "part": ${part == null ? 'null' : '"${escapeStringForJson(part)}"'},
    "year": ${year == null ? 'null' : '"${escapeStringForJson(year)}"'},
    "make": ${make == null ? 'null' : '"${escapeStringForJson(make)}"'},
    "model": ${model == null ? 'null' : '"${escapeStringForJson(model)}"'}, 
     "category": ${category == null ? 'null' : '"${escapeStringForJson(category)}"'},
    "subcategory": ${subcategory == null ? 'null' : '"${escapeStringForJson(subcategory)}"'},
    "condition": ${condition == null ? 'null' : '"${escapeStringForJson(condition)}"'},
    "location": ${location == null ? 'null' : '"${escapeStringForJson(location)}"'},
    "radiusMiles": ${radiusMiles == null ? 'null' : '"${radiusMiles}"'},
    "latitude": ${latitude == null ? 'null' : '"${latitude}"'},
    "longitude": ${longitude == null ? 'null' : '"${longitude}"'}
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SearchAutomotiveParts',
      apiUrl:
          'https://us-central1-garage-link-m0hmmx.cloudfunctions.net/searchAllParts',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}
