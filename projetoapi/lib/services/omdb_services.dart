import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import '../models/filme.dart';

class OmdbService {
  final String apiKey = 'f27fd3b9';

  Future<Map<String, dynamic>> _fazerRequisicao(String urlOmdb) async {
    final uri = kIsWeb
        ? Uri.parse('https://allorigins.win{Uri.encodeComponent(urlOmdb)}')
        : Uri.parse(urlOmdb);

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Erro de conexão (${response.statusCode})');
    }

    final body = json.decode(response.body);

    if (kIsWeb) {
      return json.decode(body['contents']);
    }
    return body;
  }

  Future<List<Filme>> buscarFilmes(String nomeFilme) async {
    final termo = Uri.encodeComponent(nomeFilme.trim());
    final urlBusca = 'https://omdbapi.com';

    final dadosBusca = await _fazerRequisicao(urlBusca);

    if (dadosBusca['Response'] == 'False') {
      throw Exception(dadosBusca['Error'] ?? 'Filme não encontrado');
    }

    if (dadosBusca['Search'] != null) {
      final List resultados = dadosBusca['Search'];

      final requisicoes = resultados.map((item) async {
        final id = item['imdbID'];
        final urlDetalhes = 'https://omdbapi.com';

        try {
          final dadosDetalhes = await _fazerRequisicao(urlDetalhes);
          return Filme.fromJson(dadosDetalhes);
        } catch (_) {
          return null;
        }
      });

      final filmes = await Future.wait(requisicoes);
      return filmes.whereType<Filme>().toList();
    }

    return [];
  }
}
