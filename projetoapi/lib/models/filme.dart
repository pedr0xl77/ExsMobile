class Filme {
  final String titulo;
  final String ano;
  final String poster;
  final String sinopse;
  final String diretor;

  Filme({
    required this.titulo,
    required this.ano,
    required this.poster,
    required this.sinopse,
    required this.diretor,
  });

  factory Filme.fromJson(Map<String, dynamic> json) {
    return Filme(
      titulo: json['Title'] ?? 'Sem título',
      ano: json['Year'] ?? 'Ano desconhecido',
      poster: json['Poster'] ?? '',
      sinopse: json['Plot'] ?? 'Sem sinopse disponível',
      diretor: json['Director'] ?? 'Desconhecido',
    );
  }
}
