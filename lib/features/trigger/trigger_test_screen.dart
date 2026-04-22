import 'package:flutter/material.dart';

class TriggerTestScreen extends StatelessWidget {
  const TriggerTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Teste de Trigger')),
      body: const Center(
        child: Text('Teste de reconhecimento de voz (ETAPA 5).'),
      ),
    );
  }
}
