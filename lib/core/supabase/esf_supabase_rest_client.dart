import 'dart:convert';
import 'dart:io';

import 'package:esf/core/supabase/esf_supabase_config.dart';

class EsfSupabaseRestClient {
  EsfSupabaseRestClient._();

  static Future<List<dynamic>> selectList(
    String table, {
    String query = 'select=*',
  }) async {
    final client = HttpClient();
    try {
      final uri = Uri.parse(EsfSupabaseConfig.restUrl(table, query));
      final request = await client.getUrl(uri);
      EsfSupabaseConfig.headers.forEach(request.headers.set);
      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException(
          'Supabase GET $table failed (${response.statusCode}): $body',
          uri: uri,
        );
      }
      final decoded = jsonDecode(body);
      if (decoded is List) {
        return decoded;
      }
      return const [];
    } finally {
      client.close(force: true);
    }
  }

  static Future<dynamic> upsertOne(
    String table,
    Map<String, dynamic> payload,
  ) async {
    final client = HttpClient();
    try {
      final uri = Uri.parse(EsfSupabaseConfig.restUrl(table));
      final request = await client.postUrl(uri);
      EsfSupabaseConfig.headers.forEach(request.headers.set);
      request.headers.set(
        'Prefer',
        'resolution=merge-duplicates,return=representation',
      );
      request.write(jsonEncode(payload));
      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException(
          'Supabase UPSERT $table failed (${response.statusCode}): $body',
          uri: uri,
        );
      }
      final decoded = jsonDecode(body);
      if (decoded is List && decoded.isNotEmpty) {
        return decoded.first;
      }
      return null;
    } finally {
      client.close(force: true);
    }
  }
}