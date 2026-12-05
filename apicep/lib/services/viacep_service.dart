import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/endereco.dart';

class ViaCepService {
  Future<Endereco?> buscarCep(String cep) async {
    // Remove traços ou espaços, deixando apenas números
    final cepLimpo = cep.replaceAll(RegExp(r'[^0-9]'), '');

    if (cepLimpo.length != 8) {
      return null;
    }

    final url = 'https://viacep.com.br';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final dados = json.decode(response.body);

      // A API retorna {"erro": true} quando o CEP tem 8 dígitos mas não existe
      if (dados['erro'] == true) {
        return null;
      }

      return Endereco.fromJson(dados);
    }

    return null;
  }
}
