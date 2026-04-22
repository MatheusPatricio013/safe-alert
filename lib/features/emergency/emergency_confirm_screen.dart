import 'package:flutter/material.dart';

class EmergencyConfirmScreen extends StatelessWidget {
  const EmergencyConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmar Emergência')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Confirmação e envio (ETAPAS 5 e 6).'),
      ),
    );
  }
}
