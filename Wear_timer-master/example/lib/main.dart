import 'package:flutter/material.dart';
import 'package:wear_timer/wear_timer.dart';

void main() {
  runApp(const WearTimerExampleApp());
}

class WearTimerExampleApp extends StatelessWidget {
  const WearTimerExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wear Timer Example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        colorScheme: const ColorScheme.dark(primary: Colors.tealAccent),
      ),
      home: const TimerSelectionScreen(), // Mudamos para uma tela de seleção
    );
  }
}

class TimerSelectionScreen extends StatefulWidget {
  const TimerSelectionScreen({super.key});

  @override
  State<TimerSelectionScreen> createState() => _TimerSelectionScreenState();
}

class _TimerSelectionScreenState extends State<TimerSelectionScreen> {
  Duration _selectedDuration = const Duration(minutes: 1); // Duração inicial

  // Opções de duração para o usuário escolher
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
            // O CircularTimerWidget agora usa a duração selecionada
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
            // Dropdown para selecionar a duração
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
              items: _durationOptions.map<DropdownMenuItem<Duration>>((
                Duration value,
              ) {
                return DropdownMenuItem<Duration>(
                  value: value,
                  child: Text(_formatDuration(value)),
                );
              }).toList(),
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
