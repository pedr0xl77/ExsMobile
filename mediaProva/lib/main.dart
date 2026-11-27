import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: TelaMedia(),
    );
  }
}

class TelaMedia extends StatefulWidget {
  const TelaMedia({super.key});

  @override
  State<TelaMedia> createState() => _TelaMediaState();
}

class _TelaMediaState extends State<TelaMedia> {
  // Controladores para pegar o que foi digitado nas 4 notas
  TextEditingController nota1Controller = TextEditingController();
  TextEditingController nota2Controller = TextEditingController();
  TextEditingController nota3Controller = TextEditingController();
  TextEditingController nota4Controller = TextEditingController();

  // Variáveis para mostrar o resultado na tela
  String resultado = "";
  String mensagem = "";

  void calcularMedia() {
    // Validação simples para ver se algum campo ficou vazio
    if (nota1Controller.text.isEmpty ||
        nota2Controller.text.isEmpty ||
        nota3Controller.text.isEmpty ||
        nota4Controller.text.isEmpty) {
      setState(() {
        resultado = "";
        mensagem = "Preencha todas as notas!";
      });
      return;
    }

    // Transformando o texto em número (double)
    double? n1 = double.tryParse(nota1Controller.text.replaceAll(',', '.'));
    double? n2 = double.tryParse(nota2Controller.text.replaceAll(',', '.'));
    double? n3 = double.tryParse(nota3Controller.text.replaceAll(',', '.'));
    double? n4 = double.tryParse(nota4Controller.text.replaceAll(',', '.'));

    // Verifica se o usuário digitou letras no lugar de números
    if (n1 == null || n2 == null || n3 == null || n4 == null) {
      setState(() {
        resultado = "";
        mensagem = "Digite apenas números válidos!";
      });
      return;
    }

    // Cálculo da média
    double media = (n1 + n2 + n3 + n4) / 4;

    // Estrutura condicional (if, else if, else)
    setState(() {
      resultado = "Média: ${media.toStringAsFixed(1)}";

      if (media < 5) {
        mensagem = "Você ficou com I. Reprovado!";
      } else if (media >= 5 && media < 6) {
        mensagem = "Você ficou com R. Precisa estudar muito!";
      } else if (media >= 6 && media < 9) {
        mensagem = "Você ficou com B. Precisa estudar um pouco mais!";
      } else {
        mensagem = "Você ficou com MB. Foi aprovado com excelência!";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de Média"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nota1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Nota 1",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nota2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Nota 2",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nota3Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Nota 3",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nota4Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Nota 4",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calcularMedia,
              child: const Text("Calcular Média"),
            ),
            const SizedBox(height: 20),
            Text(
              resultado,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              mensagem,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
