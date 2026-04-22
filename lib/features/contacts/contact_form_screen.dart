import 'package:flutter/material.dart';

class ContactFormScreen extends StatelessWidget {
  const ContactFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novo Contato')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Formulário de contato (ETAPA 4).'),
      ),
    );
  }
}
