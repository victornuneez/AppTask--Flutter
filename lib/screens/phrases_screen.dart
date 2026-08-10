import 'package:apptask_flutter/services/background_app_color.dart';
import 'package:apptask_flutter/utils/app_colors.dart';
import 'package:flutter/material.dart';
import '../models/motivational_phrase.dart';
import '../services/phrase_service.dart';

// Widget que representa la pantalla encargada de mostrar frases motivacionales
class MotivationScreen
    extends
        StatefulWidget {
  const MotivationScreen({
    super.key,
  });

  // Metodo que crea y conecta el estado con el widget MotivationScreen.
  @override
  State<
    MotivationScreen
  >
  createState() {
    return _MotivationScreenState();
  }
}

// Esta clase representa y maneja el estado de esta pantalla.
class _MotivationScreenState
    extends
        State<
          MotivationScreen
        > {
  // Objeto que provee la funcion que devuelve una frase aleatoria.
  final PhraseService phraseService = PhraseService();
  final color = BackgroundAppColor().getBackgroundColor();

  // ESTADO DE LA INTERFAZ
  MotivationalPhrase? currentPhrase;

  // Metodo que se ejecuta una vez cuando se crea la pantalla, carga una frase aleatoria al estado.
  @override
  void initState() {
    super.initState(); // Configura lo que flutter necesita para utilizar este estado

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
    // ESTRUCTURA BASICA
    return Scaffold(
      backgroundColor: color,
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

      // CENTRALIZA EL CONTENIDO PRINCIPAL
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // CREA LA CARD QUE CONTENDRA LA FRASE Y AUTOS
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
                      // MUESTRA LA FRASE
                      Text(
                        currentPhrase!.text,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.text,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),

                      // MUESTRA EL AUTOR
                      Text(
                        currentPhrase!.author,
                        style: TextStyle(
                          color: AppColors.text,
                        ),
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

            // BOTON DE REFRESCAR LA FRASE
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
