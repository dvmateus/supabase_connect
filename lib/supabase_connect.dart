import 'dart:convert';
import 'package:http/http.dart' as http;

class SupabaseConnect {
  final String supabaseUrl;
  final String supabaseKey;
  final String? schema;

  SupabaseConnect({
    required this.supabaseUrl,
    required this.supabaseKey,
    this.schema = 'public',
  });

  // Helper method to get the full URL for a table
  String _getUrl(String table) {
    return '$supabaseUrl/rest/v1/$table';
  }

  // Headers for the requests
  Map<String, String> get _headers {
    return {
      'apikey': supabaseKey,
      'Authorization': 'Bearer $supabaseKey',
      'Content-Type': 'application/json',
      'Prefer': 'return=representation',
    };
  }

  // SELECT data from a table
  Future<List<dynamic>> from(String table) async {
    final response = await http.get(
      Uri.parse(_getUrl(table)),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Falha ao carregar dados da tabela $table: ${response.statusCode}');
    }
  }

  // INSERT data into a table
  Future<dynamic> insert(String table, Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse(_getUrl(table)),
      headers: _headers,
      body: jsonEncode(data),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Falha ao inserir dados na tabela $table: ${response.statusCode}');
    }
  }

  // UPDATE data in a table
  Future<dynamic> update(String table, String id, Map<String, dynamic> data) async {
    final response = await http.patch(
      Uri.parse('${_getUrl(table)}?id=eq.$id'),
      headers: _headers,
      body: jsonEncode(data),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Falha ao atualizar dados na tabela $table: ${response.statusCode}');
    }
  }

  // DELETE data from a table
  Future<void> delete(String table, String id) async {
    final response = await http.delete(
      Uri.parse('${_getUrl(table)}?id=eq.$id'),
      headers: _headers,
    );

    if (response.statusCode != 204) {
      throw Exception('Falha ao deletar dados da tabela $table: ${response.statusCode}');
    }
  }
}