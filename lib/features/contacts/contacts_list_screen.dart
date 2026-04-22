import 'package:flutter/material.dart';

import '../../app/router.dart';

class ContactsListScreen extends StatelessWidget {
  const ContactsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contatos-chave')),
      body: const Center(
        child: Text('Lista de contatos (ETAPA 4).'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.contactForm),
        child: const Icon(Icons.add),
      ),
    );
  }
}
