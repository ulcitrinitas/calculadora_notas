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

    dynamic notas,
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
}
