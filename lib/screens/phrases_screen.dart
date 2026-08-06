import 'package:apptask_flutter/utils/app_colors.dart';
import 'package:flutter/material.dart';
import '../models/motivational_phrase.dart';
import '../services/phrase_service.dart';

class MotivationScreen
    extends
        StatefulWidget {
  const MotivationScreen({
    super.key,
  });

  @override
  State<
    MotivationScreen
  >
  createState() {
    return _MotivationScreenState(); // Cuando se necesite crear el estado de la pantalla utiliza esta clase
  }
}

// Esta clase representa el estado de esta pantalla.
class _MotivationScreenState
    extends
        State<
          MotivationScreen
        > {
  // Objeto que provee la funcion que devuelve una frase aleatoria.
  final PhraseService phraseService = PhraseService();

  // Variable que guarda datos de tipo MotivationalPhrase.
  MotivationalPhrase? currentPhrase;

  // Este metodo se ejecuta una sola vez cuando el estado de la pantalla acaba de ser creado. Carga una frase
  @override
  void initState() {
    super.initState();

    loadPhrase();
  }

  // Metodo que carga una frase en el estado y notifica a flutter el cambio de estado.
  void loadPhrase() {
    setState(
      () {
        currentPhrase = phraseService.getRandomPhrase();
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          'Frases Motivacionales',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              color: AppColors.card,
              child: SizedBox(
                width: 300,
                child: Padding(
                  padding: EdgeInsets.all(
                    20,
                  ),
                  child: Column(
                    children: [
                      Text(
                        currentPhrase!.text,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.text,
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Text(
                        currentPhrase!.author,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.text,
              ),
              onPressed: () {
                loadPhrase();
              },
              icon: Icon(
                Icons.refresh,
              ),
              label: Text(
                'Refrescar',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
