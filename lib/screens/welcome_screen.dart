import 'package:flutter/material.dart';

class WelcomeScreen
    extends
        StatelessWidget {
  const WelcomeScreen({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text(
              'Bienvenido a la App de Tareas',
            ),
            ElevatedButton(
              onPressed: () {},
              child: Text(
                'Mis tareas',
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: Text(
                'Frases del dia',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
