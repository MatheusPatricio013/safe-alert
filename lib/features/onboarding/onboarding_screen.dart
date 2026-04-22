import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/router.dart';
import 'onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<OnboardingController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Configuração Inicial')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Bem-vindo ao Safe Alert.'),
            const SizedBox(height: 8),
            const Text('Na ETAPA 2, esta tela contém o esqueleto do onboarding.'),
            const Spacer(),
            ElevatedButton(
              onPressed: controller.isLoading
                  ? null
                  : () async {
                      await controller.completeSetup();
                      if (!context.mounted) return;
                      Navigator.pushReplacementNamed(context, AppRoutes.home);
                    },
              child: Text(controller.isLoading ? 'Carregando...' : 'Continuar'),
            ),
          ],
        ),
      ),
    );
  }
}
