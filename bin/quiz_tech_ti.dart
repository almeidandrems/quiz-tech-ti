import 'package:quiz_tech_ti/perguntas.dart';
import '../lib/quiz.dart';

void main() {
  List<Map<String, dynamic>> ranking = [];
  bool continuar = true;

  print('==================================================');
  print('        🎯 BEM-VINDO AO TECH QUIZ DART 🎯         ');
  print('   Teste seus conhecimentos em Tecnologia e TI!   ');
  print('==================================================');

  while (continuar) {
    String nomeJogador = lerNomeJogador();
    List<Map<String, dynamic>> perguntas = obterPerguntas();

    int acertos = executarPartida(nomeJogador, perguntas);
    exibirResultadoFinal(nomeJogador, acertos, perguntas.length);

    ranking.add({
      'nome': nomeJogador,
      'acertos': acertos,
      'total': perguntas.length,
    });

    exibirRanking(ranking);
    continuar = perguntarJogarNovamente();
  }

  print('\nObrigado por jogar o Tech Quiz Dart! Até a próxima!');
}