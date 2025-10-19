import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'config.dart';

void main() {
  group('Teste de Integração com Supabase', () {
    late SupabaseClient client;

    setUp(() {
      client = SupabaseClient(supabaseUrl, supabaseKey);
    });

    test('Deve buscar dados da tabela db', () async {
      try {
        final response = await client.from('competencias').select().execute();


        expect(response.status, 200);
        final dados = response.data;
        expect(dados, isA<List>());
        print('Dados recebidos com sucesso!');
        print('Quantidade de registros: ${dados.length}');

        if (dados.isNotEmpty) {
          print('Primeiro registro: ${dados[0]}');
        }
      } catch (e) {
        print('Erro ao buscar dados: $e');
        expect(true, false, reason: 'Falha ao buscar dados: $e');
      }
    });

    test('Dados devem ter estrutura esperada', () async {
      try {
        final response = await client.from('competencias').select().execute();
        final dados = response.data;

        if (dados.isNotEmpty) {
          final primeiroItem = dados[0];
          expect(primeiroItem, isA<Map<String, dynamic>>());
          print('Campos disponíveis: ${primeiroItem.keys}');
        }
      } catch (e) {
        print('Erro na verificação de estrutura: $e');
      }
    });
  });
}
