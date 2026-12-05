import 'package:flutter/material.dart';
import '../models/endereco.dart';
import '../services/viacep_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();
  final ViaCepService service = ViaCepService();

  Endereco? endereco;
  bool carregando = false;
  String? mensagemErro;

  Future<void> pesquisar() async {
    setState(() {
      carregando = true;
      mensagemErro = null;
      endereco = null;
    });

    final resultado = await service.buscarCep(controller.text);

    setState(() {
      carregando = false;
      if (resultado == null) {
        mensagemErro = 'CEP inválido ou não encontrado.';
      } else {
        endereco = resultado;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consulta de CEP'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Digite o CEP (ex: 01001000)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: pesquisar,
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (carregando) const CircularProgressIndicator(),
            if (mensagemErro != null)
              Text(
                mensagemErro!,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            if (endereco != null)
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'CEP: ${endereco!.cep}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Logradouro: ${endereco!.logradouro}'),
                      Text('Bairro: ${endereco!.bairro}'),
                      Text('Cidade: ${endereco!.localidade} - ${endereco!.uf}'),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
