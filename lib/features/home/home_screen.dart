import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/router.dart';
import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Safe Alert')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ListTile(
                title: const Text('Modo escuta'),
                subtitle: Text(controller.isListening ? 'ATIVO' : 'INATIVO'),
                trailing: Switch(
                  value: controller.isListening,
                  onChanged: (_) => controller.toggleListening(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.emergencyConfirm),
              icon: const Icon(Icons.warning_amber_rounded),
              label: const Text('Acionamento Manual de Emergência'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.contacts),
              child: const Text('Contatos-chave'),
            ),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
              child: const Text('Configurações'),
            ),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.history),
              child: const Text('Histórico local'),
            ),
          ],
        ),
      ),
    );
  }
}
