import 'dart:math';
import '../models/motivational_phrase.dart';
import '../data/motivational_list_phrases.dart';

class PhraseService {
  final Random random = Random();

  MotivationalPhrase getRandomPhrase() {
    // Crea una posicion aleatoria entre 0 y 9.
    final index = random.nextInt(
      motivationalPhrases.length,
    );

    return motivationalPhrases[index]; // devolvemos el objeto aleatorio de frases.
  }
}
