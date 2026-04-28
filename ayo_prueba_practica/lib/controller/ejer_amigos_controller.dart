import '../model/ejer_amigos_model.dart';

class AmigosController {
  String procesarAmigos(String a, String b) {
    // Validaciones de campos vacíos
    if (a.isEmpty || b.isEmpty) {
      return 'Los campos están vacíos';
    }

    // Convertir en entero
    int? numa = int.tryParse(a);
    int? numb = int.tryParse(b);

    // Validar que sean números válidos
    if (numa == null || numb == null) {
      return 'Ingrese números válidos';
    }

    final resultado = AmigosModelo(a: numa, b: numb);

    if (resultado.sonAmigos()) {
      return 'Son números amigos';
    } else {
      if (numa <= 0 || numb <= 0) {
        return 'Deben ser enteros positivos';
      }
      if (numa == numb) {
        return 'Los números deben ser diferentes';
      }
      return 'No son números amigos';
    }
  }
}