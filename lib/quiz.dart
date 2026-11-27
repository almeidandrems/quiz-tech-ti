import 'dart:io';
import 'dart:math';

String lerNomeJogador() {
  while (true) {
    stdout.write('\nDigite seu nome para começar: ');
    String? nome = stdin.readLineSync();

    if (nome != null && nome.trim().isNotEmpty) {
      return nome.trim();
    }
    print('⚠️ Nome inválido! Por favor, digite seu nome.');
  }
}

String lerAlternativaValida() {
  const opcoesValidas = ['A', 'B', 'C', 'D'];

  while (true) {
    stdout.write('Sua resposta (A, B, C ou D): ');
    String? entrada = stdin.readLineSync();

    if (entrada != null) {
      String respostaFormatada = entrada.trim().toUpperCase();
      if (opcoesValidas.contains(respostaFormatada)) {
        return respostaFormatada;
      }
    }
    print('❌ Opção inválida! Digite apenas A, B, C ou D.');
  }
}

int executarPartida(String nomeJogador, List<Map<String, dynamic>> perguntas) {
  int acertos = 0;

  // Extra: embaralha uma cópia da lista de perguntas a cada partida
  List<Map<String, dynamic>> listaEmbaralhada = List.from(perguntas);
  listaEmbaralhada.shuffle(Random());

  print('\n🚀 Boa sorte, $nomeJogador! O quiz vai começar...\n');

  // Requisito obrigatório: estrutura de repetição for percorrendo a lista
  for (int i = 0; i < listaEmbaralhada.length; i++) {
    var item = listaEmbaralhada[i];

    print('--------------------------------------------------');
    print('Pergunta ${i + 1} de ${listaEmbaralhada.length}:');
    print(item['pergunta']);
    print('');

    for (String alt in item['alternativas']) {
      print('  $alt');
    }
    print('');

    String respostaUsuario = lerAlternativaValida();
    String respostaCorreta = item['correta'];

    if (respostaUsuario == respostaCorreta) {
      print('✅ Parabéns, $nomeJogador! Você acertou!');
      acertos++;
    } else {
      print('❌ Resposta incorreta! A alternativa certa era: $respostaCorreta.');
    }
    print('');
  }

  return acertos;
}

void exibirResultadoFinal(String nome, int acertos, int total) {
  double percentual = (acertos / total) * 100;

  print('==================================================');
  print('🏁 FIM DE JOGO, ${nome.toUpperCase()}!');
  print('📊 Pontuação: $acertos de $total perguntas corretas (${percentual.toStringAsFixed(0)}%)');

  if (acertos == total) {
    print('🏆 Desempenho: PERFEITO! Você domina totalmente o assunto!');
  } else if (acertos >= (total * 0.6)) {
    print('👏 Desempenho: MUITO BOM! Mandou bem demais!');
  } else if (acertos > 0) {
    print('📚 Desempenho: BOM COMEÇO! Vale revisar alguns conceitos.');
  } else {
    print('💡 Desempenho: NÃO DESANIME! Tente novamente para melhorar.');
  }
  print('==================================================\n');
}

void exibirRanking(List<Map<String, dynamic>> ranking) {
  if (ranking.isEmpty) return;

  // Ordena do maior para o menor número de acertos
  ranking.sort((a, b) => b['acertos'].compareTo(a['acertos']));

  print('🏅 RANKING DA SESSÃO:');
  for (int i = 0; i < ranking.length; i++) {
    var r = ranking[i];
    print('${i + 1}º lugar - ${r['nome']}: ${r['acertos']}/${r['total']} acertos');
  }
  print('');
}

bool perguntarJogarNovamente() {
  while (true) {
    stdout.write('Deseja jogar novamente? (S/N): ');
    String? resp = stdin.readLineSync();

    if (resp != null) {
      String r = resp.trim().toUpperCase();
      if (r == 'S' || r == 'SIM') return true;
      if (r == 'N' || r == 'NAO' || r == 'NÃO') return false;
    }
    print('Digite S para Sim ou N para Não.');
  }
}