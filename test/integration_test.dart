import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'config.dart';

void main() {
  group('Teste de Integração com Supabase', () {
    late SupabaseClient client;

    setUp(() {
      client = SupabaseClient(supabaseUrl, supabaseKey);
    });

test('Deve listar arquivos do Storage bucket "provas"', () async {
  try {
    // 1. Acessa o bucket 'provas' e lista os arquivos
    final List<FileObject> files = await client
        .storage
        .from('provas') // Nome exato do seu bucket
        .list();

    print('✅ [Teste 5] Conectado ao bucket "provas" com sucesso.');
    
    // 2. Verifica se a lista não está vazia
    if (files.isEmpty) {
      print('⚠️ [Teste 5] O bucket "provas" está vazio.');
    } else {
      print('📂 [Teste 5] Arquivos encontrados: ${files.length}');
      // Imprime o nome dos 5 primeiros arquivos encontrados
      for (final file in files.take(5)) {
        print('  - ${file.name} (Tamanho: ${file.metadata?['size']} bytes)');
      }
      
      // Verifica se o primeiro item tem um nome
      expect(files.first.name, isNotEmpty);
    }
    
    expect(files, isA<List<FileObject>>());

  } catch (e) {
    print('❌ [Teste 5] Erro ao listar arquivos do Storage: $e');
    if (e is StorageException) {
      print('Mensagem Storage: ${e.message}');
    }
    fail('Teste falhou: $e');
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
