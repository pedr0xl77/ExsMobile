import 'package:flutter/material.dart';
import 'models/filme.dart';
import 'services/omdb_services.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const BuscaFilmesPage(),
    );
  }
}

class BuscaFilmesPage extends StatefulWidget {
  const BuscaFilmesPage({super.key});

  @override
  State<BuscaFilmesPage> createState() => _BuscaFilmesPageState();
}

class _BuscaFilmesPageState extends State<BuscaFilmesPage> {
  final TextEditingController _controller = TextEditingController();
  final OmdbService _omdbService = OmdbService();
  List<Filme> _filmes = [];
  bool _carregando = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pesquisar() async {
    if (_controller.text.trim().isEmpty) return;

    FocusScope.of(context).unfocus(); // Fecha o teclado
    setState(() => _carregando = true);

    try {
      final resultados = await _omdbService.buscarFilmes(_controller.text);
      if (!mounted) return;
      setState(() {
        _filmes = resultados;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao buscar filmes: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _carregando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Consulta OMDb API')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _pesquisar(),
                    decoration: const InputDecoration(
                      labelText: 'Nome do filme (em inglês)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _carregando ? null : _pesquisar,
                  child: const Text('Buscar'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_carregando)
              const CircularProgressIndicator()
            else if (_filmes.isEmpty)
              const Expanded(
                child: Center(
                  child: Text('Nenhum filme encontrado. Faça uma busca!'),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _filmes.length,
                  itemBuilder: (context, index) {
                    final filme = _filmes[index];
                    return Card(
                      child: ListTile(
                        leading: filme.poster != 'N/A' && filme.poster.isNotEmpty
                            ? Image.network(
                                filme.poster,
                                width: 50,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                              )
                            : const Icon(Icons.movie),
                        title: Text('${filme.titulo} (${filme.ano})'),
                        subtitle: Text(
                          'Diretor: ${filme.diretor}\n${filme.sinopse}',
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
