/// Esse programa simula a população de coelhos ao longo de 25 meses.
/// Aqui consideramos que a população de coelhos jovens somente pode reproduzir
/// um mês após virarem adultos.
library;

void main() {
  int jovens = 2;
  int adultos = 0;
  int meses = 25;

  print ("=== Simulação dos $meses meses ===\n");
  for (int mes = 1; mes <= meses; mes++) {
    int novosAdultos = jovens;
    int novosJovens = adultos;
    
    adultos += novosAdultos;
    jovens = novosJovens;
    
    if (mes > 12) {
        jovens = (jovens * 0.25).floor();
        adultos = (adultos * 0.25).floor();
    }
    
    int total = adultos + jovens;
    
    print("Fim do Mês $mes: População de coelhos: $total, Jovens: $jovens, Adultos: $adultos");
    
    if (mes == 12) print("\n=== Simulação com redução de 75% na população ===\n");
    
    if (total <= 0 ) {
      print("\nToda população foi exterminada no mês $mes.");
      break;
    }
  }
}
