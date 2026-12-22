// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
import 'package:cloud_functions/cloud_functions.dart';

Future<dynamic> callSearchAutomotiveParts(
  String? make,
  String? model,
  String? year,
  String? part,
  String? location,
) async {
  try {
    final callable = FirebaseFunctions.instanceFor(
      region: 'us-central1',
    ).httpsCallable('searchAutomotiveParts');

    final result = await callable.call({
      'make': make,
      'model': model,
      'year': year,
      'part': part,
      'location': location,
    });

    return result.data;
  } catch (e) {
    print('PartFit search error: $e');
    rethrow;
  }
}
