class Aluno {
  final String nome;
  final String matricula;
  final String disciplina;

  double mediaF = 0.0;

  final List<double> notas;

  Aluno({
    required this.nome,
    required this.matricula,
    required this.disciplina,

    required notas,
  });

  // ──── Cálculo da média ponderada ────────────────────
  // Prova 1 (35%) + Prova 2 (35%) + Trabalho (20%) + Participação (10%)

  double get mediaFinal {
    if (notas.length != 4) {
      throw Exception("Precisa ter 4 notas");
    }

    mediaF =
        (notas[0] * 0.35) +
        (notas[1] * 0.35) +
        (notas[2] * 0.20) +
        (notas[3] * 0.10);

    return mediaF;
  }

  bool get aprovado => mediaF >= 6.0;

  String get situacao => aprovado ? "Aprovado" : "Reprovado";

  // Mensagem personalizada conforme a média
  String get mensagem {
    if (mediaFinal >= 9.0) return 'Excelente desempenho! Continue assim!';
    if (mediaFinal >= 7.5) return 'Muito bom! Você está no caminho certo.';
    if (mediaFinal >= 6.0) return 'Aprovado! Mas há espaço para melhorar.';
    if (mediaFinal >= 4.0)
      return 'Não foi dessa vez. Estude mais para a próxima!';
    return 'Resultado baixo. Procure o professor para orientação.';
  }

  Aluno comNotas({required List<double> notas}) {
    return Aluno(
      nome: nome,
      matricula: matricula,
      disciplina: disciplina,
      notas: notas,
    );
  }
}
