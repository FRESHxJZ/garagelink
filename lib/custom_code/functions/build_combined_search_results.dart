import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

/// Combines online automotive part results and GarageLink user listings into
/// one list.
List<SearchResultItemStruct> buildCombinedSearchResults(
  List<dynamic> onlineResults,
  List<PartListingsRecord> garageLinkResults,
  String sellerFilter,
  String? partQuery,
  int? year,
  String? make,
  String? model,
) {
  // Server validates web products. Store rows are leads, not stock claims.
  final stores = <SearchResultItemStruct>[];
  Set<String> words(String text) => text
      .toLowerCase()
      .replaceAll(
          RegExp(r'\b(head[ -]?lamps?|head[ -]?lights?)\b'), 'headlight')
      .replaceAll(RegExp(r'\b(driver|drivers|lh)\b'), 'left')
      .replaceAll(RegExp(r'\b(passenger|passengers|rh)\b'), 'right')
      .split(RegExp(r'[^a-z0-9]+'))
      .where((w) => w.isNotEmpty && !['side', 'for', 'the', 'of'].contains(w))
      .map((w) => w.length > 3 && w.endsWith('s') && !w.endsWith('ss')
          ? w.substring(0, w.length - 1)
          : w)
      .toSet();
  final wanted = words(partQuery ?? '');
  bool matchesListing(String title, String description) {
    final found = words(title);
    if (!found.containsAll(wanted)) return false;
    final extra = found.difference(wanted);
    if (extra.intersection({
      'bulb',
      'cover',
      'bracket',
      'socket',
      'connector',
      'wiring',
      'harnes',
      'harness',
      'restoration',
      'sticker',
      'decal',
      'ballast',
      'switch',
      'bezel',
      'relay'
    }).isNotEmpty) return false;
    if (wanted.contains('headlight') &&
        !wanted.contains('bulb') &&
        RegExp(r'\b(\d{4,5}k|h11|9005|9006|hi[ /-]+lo)\b', caseSensitive: false)
            .hasMatch(title)) return false;
    return !RegExp(
            r'\b(part(?:ing|s)?[ -]?out|donor car|for parts|whole car|videos?|tutorials?)\b',
            caseSensitive: false)
        .hasMatch(title + ' ' + description);
  }

  final wantYear = (year ?? 0) > 0 ? year : null;
  final wantMake = (make ?? '').trim().toLowerCase();
  final wantModel = (model ?? '').trim().toLowerCase();

  final List<SearchResultItemStruct> combined = [];

  for (final raw in onlineResults) {
    if (raw is! Map) continue;
    final item = raw;
    if (const [
      'sold',
      'discontinued',
      'out_of_stock',
      'unavailable',
      'ended',
      'removed'
    ].contains(item['availabilityStatus'])) continue;
    if (item['sourceGroup'] == 'nearby_store') {
      stores.add(SearchResultItemStruct(
        source: (item['source'] ?? 'Nearby store').toString(),
        title: (item['title'] ?? '').toString(),
        price: (item['phone'] ?? '').toString(),
        conditionStatus: 'Call to check stock · Tap for directions',
        sourceUrl: (item['mapsUrl'] ?? item['link'] ?? '').toString(),
        imageUrl: '',
      ));
      continue;
    }
    final sourceUrl = item['link'] ??
        item['url'] ??
        item['productUrl'] ??
        item['product_url'] ??
        item['externalUrl'] ??
        item['external_url'] ??
        item['listingUrl'] ??
        item['listing_url'] ??
        item['sourceUrl'] ??
        item['source_url'] ??
        item['storeUrl'] ??
        item['store_url'] ??
        '';
    final rawImage = item['imageUrl'] ??
        item['image_url'] ??
        item['image'] ??
        item['thumbnailUrl'] ??
        item['thumbnail_url'] ??
        item['thumbnail'] ??
        item['imageLink'] ??
        item['image_link'] ??
        item['productImage'] ??
        item['product_image'] ??
        '';
    final imageUrl = rawImage is List
        ? (rawImage.isEmpty
            ? ''
            : rawImage.first is Map
                ? (rawImage.first['url'] ??
                        rawImage.first['src'] ??
                        rawImage.first['imageUrl'] ??
                        '')
                    .toString()
                : rawImage.first.toString())
        : rawImage is Map
            ? (rawImage['url'] ?? rawImage['src'] ?? rawImage['imageUrl'] ?? '')
                .toString()
            : rawImage.toString();

    combined.add(
      SearchResultItemStruct(
        source:
            (item['source'] ?? item['sourceName'] ?? item['seller'] ?? 'Retail')
                .toString(),
        title: (item['title'] ??
                item['partName'] ??
                item['part_name'] ??
                item['productTitle'] ??
                item['name'] ??
                'Automotive Part')
            .toString(),
        price: (item['price'] ?? item['salePrice'] ?? item['sale_price'] ?? '')
            .toString(),
        conditionStatus:
            (item['conditionStatus'] ?? 'unverified') == 'unverified'
                ? (item['availabilityStatus'] == 'in_stock'
                    ? 'In stock at last check · View product'
                    : 'Check availability · View listing')
                : item['conditionStatus'].toString(),
        imageUrl: imageUrl,
        sourceUrl: sourceUrl.toString(),
      ),
    );
  }

  for (final listing in garageLinkResults) {
    if (listing.status.trim().toLowerCase() != 'active') continue;
    if (RegExp(
            r'\b(sold|discontinued|out of stock|no longer available|part not found|unavailable)\b',
            caseSensitive: false)
        .hasMatch(listing.partName + ' ' + listing.partDescription)) continue;
    if (!matchesListing(listing.partName, listing.partDescription)) continue;
    if (wantYear != null && listing.year != wantYear) continue;
    if (wantMake.isNotEmpty && listing.make.trim().toLowerCase() != wantMake) {
      continue;
    }
    if (wantModel.isNotEmpty &&
        listing.model.trim().toLowerCase() != wantModel) {
      continue;
    }
    final images =
        listing.imageUrls.where((url) => url.trim().isNotEmpty).toList();
    final image = images.isNotEmpty ? images.first : '';

    combined.add(
      SearchResultItemStruct(
        source: 'GarageLink',
        listingId: listing.reference.id,
        title: listing.partName,
        price: '\$${listing.price.toStringAsFixed(2)}',
        conditionStatus: listing.condition,
        imageUrl: image,
        sourceUrl: '',
      ),
    );
  }

  combined.addAll(stores);
  if (sellerFilter == 'Retail') {
    return combined.where((item) => item.source != 'GarageLink').toList();
  }

  if (sellerFilter == 'Garage_Link') {
    return combined.where((item) => item.source == 'GarageLink').toList();
  }

  return combined;
}
