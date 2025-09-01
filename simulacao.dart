void main() {
  
  int coelhos_jovens = 2;
  int coelhos_adultos = 0;
  int mes = 0;
  
  print("--- FASE DE CRESCIMENTO (12 meses) ---");
  
  for (mes = 1; mes <= 12; mes++) {
    
    coelhos_adultos += coelhos_jovens;

    coelhos_jovens = coelhos_adultos;

    int populacaoTotal = coelhos_jovens + coelhos_adultos;
    print("Fim do Mês $mes: População de coelhos: $populacaoTotal, Jovens: $coelhos_jovens, Adultos: $coelhos_adultos");
  }
  
  print("\n--- INTRODUÇÃO DO PREDADOR ---");
  print("A partir do mês 13, um predador reduz 75% da população a cada mês.\n");
  
  for (int mesComPredador = 13; mesComPredador <= 24; mesComPredador++) {
    int novosAdultos = coelhos_jovens;
    int novosJovens = coelhos_adultos;
    
    coelhos_adultos += novosAdultos;
    coelhos_jovens = novosJovens;
    
    double fatorSobrevivencia = 0.25;
    
    coelhos_jovens = (coelhos_jovens * fatorSobrevivencia).round();
    coelhos_adultos = (coelhos_adultos * fatorSobrevivencia).round();
    
    int populacaoTotal = coelhos_jovens + coelhos_adultos;
    
    print("Fim do Mês $mesComPredador: População de coelhos: $populacaoTotal, Jovens: $coelhos_jovens, Adultos: $coelhos_adultos");
    
    if (populacaoTotal == 0) {
      print("\n⚠  A população de coelhos foi extinta no mês $mesComPredador!");
      break;
    }
  }
  
  print("\n=== FIM DA SIMULAÇÃO ===");
  
  int populacaoFinal = coelhos_jovens + coelhos_adultos;
  if (populacaoFinal > 0) {
    print("População final: $populacaoFinal coelhos (Jovens: $coelhos_jovens, Adultos: $coelhos_adultos)");
  } else {
    print("A população foi completamente extinta devido à predação.");
  }
}