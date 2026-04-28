class AmigosModelo {
  final int a;
  final int b;

  // CONSTRUCTOR
  AmigosModelo({
    required this.a,
    required this.b
  });

  // LOS CALCULOS

  int SumaDivisores(int n) {
    int suma = 0;
    for (int i = 1; i <= n ~/ 2; i++) {
      if (n % i == 0) {
        suma += i;
      }
    }
    return suma;
  }

  bool sonAmigos() {
    if (a <= 0 || b <= 0 || a == b) {
      return false;
    }
    return SumaDivisores(a) == b && SumaDivisores(b) == a;
  }
}