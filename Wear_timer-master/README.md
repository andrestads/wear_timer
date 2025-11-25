# ⏱️ wear_timer

Um package Flutter que fornece um **timer circular interativo**, otimizado para **dispositivos vestíveis (smartwatches com Wear OS)**.

O widget principal, `CircularTimerWidget`, foi projetado para funcionar bem em telas pequenas, com interface simples e interações por toque, ideal para uso em relógios inteligentes.

## 📦 Descrição do package

O `wear_timer` é um Flutter package que expõe um único widget principal:

- `CircularTimerWidget` – um timer circular com:
  - Contagem regressiva baseada em uma `Duration` configurável;
  - Exibição do tempo restante em formato `mm:ss`;
  - Visual circular minimalista, adequado para telas pequenas (como Wear OS);
  - Reação a gestos:
    - **Toque**: iniciar / pausar o timer;
    - **Toque longo (long press)**: resetar o timer para o valor inicial;
  - Callback para ser notificado quando o timer chegar a zero.

Este package também inclui:

- Projeto `example/` demonstrando o uso do widget em um app Flutter para Wear OS;
- Testes unitários cobrindo funcionalidade principal (formatação e mudança de estado do widget).

## 🧩 Descrição do widget `CircularTimerWidget`

O `CircularTimerWidget` foi pensado para:

- **Smartwatches com Wear OS**:
  - Layout circular;
  - Poucas informações em tela (tempo + rótulo);
  - Boa legibilidade em telas pequenas e/ou redondas.
- **Interações simples**:
  - Um toque para iniciar/pausar;
  - Toque longo para resetar;
  - Ideal para uso em contextos como:
    - Treinos curtos;
    - Técnicas de foco (pomodoro, por exemplo);
    - Cozinha / lembretes rápidos;
    - Qualquer situação em que um timer rápido seja útil no pulso.

### Principais comportamentos

- Ao ser criado, o timer inicia **pausado**, com o tempo completo (por exemplo, `01:00` se `duration = 1 minuto`).
- **Toque simples** no widget:
  - Se estiver pausado → inicia o timer (contagem regressiva);
  - Se estiver rodando → pausa o timer.
- **Toque longo**:
  - Reseta o timer para o valor original definido em `duration`.
- Ao chegar em `00:00`, o timer:
  - Para automaticamente;
  - Dispara o callback `onFinished`, se fornecido.

## ⚙️ Instalação

Você pode usar o package de duas formas.

### 1. Via `path` (desenvolvimento local)

Se você está trabalhando localmente com o código, no `pubspec.yaml` do seu app:

```yaml
dependencies:
  flutter:
    sdk: flutter
  wear_timer:
    path: ../wear_timer
```

Ajuste o caminho conforme a estrutura do seu projeto.

### 2. Via Git (repositório público no GitHub)

Depois de publicar o repositório no GitHub, algo como:

```yaml
dependencies:
  flutter:
    sdk: flutter
  wear_timer:
    git:
      url: https://github.com/SEU-USUARIO/wear_timer.git
      ref: main
```

Substitua `SEU-USUARIO` pelo seu usuário do GitHub e `ref` pelo branch/tag desejado.

## 🧭 Uso Básico

### Importando o package

```dart
import 'package:wear_timer/wear_timer.dart';
```

### Exemplo simples de uso

```dart
import 'package:flutter/material.dart';
import 'package:wear_timer/wear_timer.dart';

class SimpleTimerExample extends StatelessWidget {
  const SimpleTimerExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: CircularTimerWidget(
          duration: const Duration(minutes: 1),
          size: 140,
          strokeWidth: 8,
          onFinished: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Timer finalizado!'),
                duration: Duration(seconds: 2),
              ),
            );
          },
        ),
      ),
    );
  }
}
```

## 🔧 Propriedades do `CircularTimerWidget`

```dart
class CircularTimerWidget extends StatefulWidget {
  const CircularTimerWidget({
    Key? key,
    required this.duration,
    this.onFinished,
    this.size = 120,
    this.strokeWidth = 6,
    this.backgroundColor = const Color(0xFF424242),
    this.progressColor = Colors.tealAccent,
    this.showTimeText = true,
  }) : super(key: key);

  final Duration duration;
  final VoidCallback? onFinished;
  final double size;
  final double strokeWidth;
  final Color backgroundColor;
  final Color progressColor;
  final bool showTimeText;
}
```

### Descrição dos parâmetros

- **`duration`** (obrigatório):  
  Tempo total do timer (`Duration`).  
  Ex.: `Duration(seconds: 30)`, `Duration(minutes: 1)`.

- **`onFinished`**:  
  Callback chamado quando o timer chega a `00:00`.

- **`size`**:  
  Tamanho em pixels do widget (largura e altura). Ideal para relógios: algo entre `100` e `160`.

- **`strokeWidth`**:  
  Espessura do círculo de progresso.

- **`backgroundColor`**:  
  Cor do círculo de fundo (trilha).

- **`progressColor`**:  
  Cor do arco de progresso.

- **`showTimeText`**:  
  Se `true`, mostra o tempo restante (`mm:ss`) + o rótulo ("Iniciar" / "Pausar") no centro do círculo.

## 🕹️ Exemplo interativo (selecionando o tempo no `example/`)

No projeto `example/` incluído no package, há uma tela que permite escolher a duração do timer e demonstrar o widget em um contexto de smartwatch (Wear OS):

```dart
class TimerSelectionScreen extends StatefulWidget {
  const TimerSelectionScreen({super.key});

  @override
  State<TimerSelectionScreen> createState() => _TimerSelectionScreenState();
}

class _TimerSelectionScreenState extends State<TimerSelectionScreen> {
  Duration _selectedDuration = const Duration(minutes: 1);

  final List<Duration> _durationOptions = [
    const Duration(seconds: 15),
    const Duration(seconds: 30),
    const Duration(minutes: 1),
    const Duration(minutes: 2),
    const Duration(minutes: 5),
    const Duration(minutes: 10),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularTimerWidget(
              duration: _selectedDuration,
              size: 140,
              strokeWidth: 8,
              onFinished: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Timer finalizado!'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            DropdownButton<Duration>(
              value: _selectedDuration,
              dropdownColor: Colors.grey[800],
              style: const TextStyle(color: Colors.white, fontSize: 16),
              icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
              onChanged: (Duration? newValue) {
                if (newValue != null) {
                  setState(() {
                    _selectedDuration = newValue;
                  });
                }
              },
              items: _durationOptions
                  .map<DropdownMenuItem<Duration>>(
                    (Duration value) => DropdownMenuItem<Duration>(
                      value: value,
                      child: Text(_formatDuration(value)),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
```

## ⌚ Rodando o exemplo em um emulador Wear OS

1. Crie um emulador Wear OS no Android Studio  
   (Tools → Device Manager → Create Device → categoria **Wear OS**).  
2. No terminal, vá até a pasta `example/`:

```bash
cd example
flutter pub get
flutter run
```

3. Selecione o emulador Wear OS como dispositivo alvo.

Isso demonstra o widget exatamente no contexto esperado (smartwatch com Wear OS).

## ✅ Testes Unitários

O package inclui testes em `test/wear_timer_test.dart` cobrindo:

- **Formato de exibição** inicial do tempo (`01:00` quando `duration = 1 min`);
- **Mudança de estado** do widget ao toque (texto "Iniciar" → "Pausar").

Para rodar os testes:

```bash
flutter test
```

## 📷 Captura de tela

<img width="311" height="315" alt="image" src="https://github.com/user-attachments/assets/58c0d0e9-17a1-4c18-a98d-cbe1efa9307f" />



```text
MIT License
Copyright (c) 2025 Rodrigo Noelli Duarte, Bruno Andres e William Ucha.
```
