import 'package:flutter/material.dart';

import '../../app/router.dart';

class TriggerSettingsScreen extends StatelessWidget {
  const TriggerSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Palavra-chave')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Configuração de palavra-chave (ETAPA 4).'),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.triggerTest),
              child: const Text('Testar reconhecimento'),
            ),
          ],
        ),
      ),
    );
  }
}
