# ETAPA 1 — Arquitetura da V1 (Android-first, local-first)

## 1) Arquitetura final proposta

Para priorizar **velocidade**, **baixo custo** e **simplicidade**, a V1 será um app Flutter com arquitetura local-first e sem backend.

### Princípios
- **Sem backend na V1**: todo estado e histórico ficam no dispositivo.
- **Fluxos simples e confiáveis**: integração via intents/deep links para SMS e WhatsApp, sem API empresarial.
- **Organização por features + core**: separa telas, regras e integrações para facilitar evolução.
- **Gerenciamento de estado simples**: Provider + ChangeNotifier para curva de aprendizado baixa e implementação rápida.

### Camadas
- **UI (features/screens + widgets)**
  - Telas e componentes visuais.
- **Application (controllers/viewmodels)**
  - Orquestra ações de emergência, trigger por voz, loading/error state.
- **Domain leve (models + enums)**
  - Entidades: contato, configurações, evento histórico.
- **Infra (services + repositories + storage)**
  - Speech-to-text, localização, template de mensagem, launcher de SMS/WhatsApp, persistência Hive.

### Fluxo macro de emergência
1. Usuário aciona via botão manual **ou** trigger por palavra-chave.
2. App tenta obter localização atual.
3. App renderiza template final de mensagem (com ou sem link de localização).
4. Abre fluxo de confirmação.
5. Dispara por SMS (intent com mensagem pré-preenchida) e/ou WhatsApp (deep link).
6. Registra evento no histórico local.

---

## 2) Bibliotecas/pacotes da V1

> Objetivo: escolher bibliotecas maduras, populares e com pouca fricção para MVP.

1. **provider**
   - Estado simples, direto e rápido para MVP.
   - Menos boilerplate que BLoC para este escopo.

2. **hive** e **hive_flutter**
   - Persistência local leve, rápida e sem setup pesado de SQL.
   - Ideal para objetos simples (contatos, configs, histórico).

3. **path_provider**
   - Suporte de diretórios locais para Hive.

4. **uuid**
   - Geração de IDs locais para contatos e eventos de histórico.

5. **geolocator**
   - Captura de localização e checagem de serviço/permissão de forma prática.

6. **permission_handler**
   - Solicitação e checagem de permissões (microfone, localização etc.) em fluxo de onboarding.

7. **speech_to_text**
   - Reconhecimento de fala pragmático para detectar palavra-chave.
   - Bom para V1 sem wake-word offline avançado.

8. **url_launcher**
   - Abre SMS app e WhatsApp via URI/deep link.

9. **intl**
   - Formatação de data/hora na mensagem e no histórico.

10. **flutter_lints** (dev_dependency)
    - Qualidade mínima de código sem esforço alto.

### Observações técnicas importantes (V1)
- O `speech_to_text` **não é wake-word contínuo em background 24/7**. Na V1, o modo escuta será ativado pelo usuário e funcionará em primeiro plano.
- SMS na V1 abrirá o app de mensagens com texto pronto (menor fricção regulatória e técnica).
- WhatsApp usará deep link `wa.me`/`https://api.whatsapp.com/send` para mensagem pré-preenchida.

---

## 3) Árvore de pastas do projeto

```text
safe_alert/
├── android/
├── ios/                         # Mantido pelo Flutter, mas fora do foco da V1
├── lib/
│   ├── app/
│   │   ├── app.dart
│   │   ├── router.dart
│   │   └── theme.dart
│   ├── core/
│   │   ├── models/
│   │   │   ├── emergency_contact.dart
│   │   │   ├── app_settings.dart
│   │   │   └── emergency_event.dart
│   │   ├── storage/
│   │   │   ├── hive_boxes.dart
│   │   │   ├── hive_adapters.dart
│   │   │   └── local_storage_service.dart
│   │   ├── services/
│   │   │   ├── location_service.dart
│   │   │   ├── speech_service.dart
│   │   │   ├── message_template_service.dart
│   │   │   ├── sms_service.dart
│   │   │   ├── whatsapp_service.dart
│   │   │   └── permissions_service.dart
│   │   ├── repositories/
│   │   │   ├── contacts_repository.dart
│   │   │   ├── settings_repository.dart
│   │   │   └── history_repository.dart
│   │   └── utils/
│   │       ├── phone_utils.dart
│   │       ├── date_time_utils.dart
│   │       └── constants.dart
│   ├── features/
│   │   ├── splash/
│   │   │   └── splash_screen.dart
│   │   ├── onboarding/
│   │   │   ├── onboarding_screen.dart
│   │   │   └── onboarding_controller.dart
│   │   ├── home/
│   │   │   ├── home_screen.dart
│   │   │   └── home_controller.dart
│   │   ├── contacts/
│   │   │   ├── contacts_list_screen.dart
│   │   │   ├── contact_form_screen.dart
│   │   │   └── contacts_controller.dart
│   │   ├── trigger/
│   │   │   ├── trigger_settings_screen.dart
│   │   │   ├── trigger_test_screen.dart
│   │   │   └── trigger_controller.dart
│   │   ├── emergency/
│   │   │   ├── emergency_confirm_screen.dart
│   │   │   └── emergency_controller.dart
│   │   ├── settings/
│   │   │   ├── settings_screen.dart
│   │   │   └── settings_controller.dart
│   │   └── history/
│   │       ├── history_screen.dart
│   │       └── history_controller.dart
│   └── main.dart
├── test/
├── pubspec.yaml
└── README.md
```

---

## 4) Decisões de produto para manter rapidez/custo baixo

- **Sem backend e sem autenticação** na V1.
- **Sem envio automático silencioso de SMS** (evita permissões sensíveis/complexidade de publicação).
- **Disparo assistido**: usuário confirma o envio no fluxo final.
- **Trigger por fala em modo escuta manual (foreground)**: entrega valor real com menor risco técnico.
- **Histórico local** suficiente para validação inicial com usuários.

---

## 5) O que vem na ETAPA 2

- `main.dart`, `app.dart`, `router.dart`, `theme.dart`.
- Estrutura inicial dos módulos, navegação e telas-base.
- Bootstrap do Provider e inicialização do Hive.
