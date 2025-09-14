import 'dart:convert';
import 'package:http/http.dart' as http;

import '../constants/api_end_point.dart';
import '../models/card_group_api_response.dart';

class FampayApiService {
  Future<List<HcGroup>> fetchHcGroups() async {
    final response = await http.get(Uri.parse(contextualCardsApiUrl));
    if (response.statusCode != 200) {
      throw Exception("Failed to fetch data. Status: ${response.statusCode}");
    }

    final List<dynamic> decoded = json.decode(response.body);
    if (decoded.isEmpty) {
      return [];
    }

    final first = CardGroupApiResponse.fromJson(decoded[0]);

    if (first.hcGroups == null || first.hcGroups.isEmpty) {
      return [];
    }
    return first.hcGroups ?? [];
  }
}
