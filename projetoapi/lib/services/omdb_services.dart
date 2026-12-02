import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/filme.dart';

class OmdbService {
  final String apiKey = 'f27fd3b9';

  Future<List<Filme>> buscarFilmes(String nomeFilme) async {
    List<Filme> listaFilmes = [];

    // Use https para evitar bloqueios em dispositivos móveis atuais
    final urlBusca = 'https://omdbapi.com';
    final responseBusca = await http.get(Uri.parse(urlBusca));

    if (responseBusca.statusCode == 200) {
      final dadosBusca = json.decode(responseBusca.body);

      if (dadosBusca['Search'] != null) {
        for (var item in dadosBusca['Search']) {
          final imdbID = item['imdbID'];

          final urlDetalhes = 'https://omdbapi.com';
          final responseDetalhes = await http.get(Uri.parse(urlDetalhes));

          if (responseDetalhes.statusCode == 200) {
            final dadosDetalhes = json.decode(responseDetalhes.body);
            listaFilmes.add(Filme.fromJson(dadosDetalhes));
          }
        }
      }
    }

    return listaFilmes;
  }
}
