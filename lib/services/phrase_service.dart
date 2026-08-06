import 'dart:math';
import '../models/motivational_phrase.dart';
import '../data/motivational_list_phrases.dart';

// Clase que contiene el metodo para obtener una frase motivacional aleatoria.
class PhraseService {
  final Random random = Random();

  MotivationalPhrase getRandomPhrase() {
    // Crea una posicion aleatoria entre 0 y 9.
    final index = random.nextInt(
      motivationalPhrases.length,
    );

    return motivationalPhrases[index]; // devolvemos una frase aleatoria.
  }
}
