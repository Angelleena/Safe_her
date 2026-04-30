import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../../core/services/sos_service.dart';

class VoiceSOSScreen extends StatefulWidget {
  const VoiceSOSScreen({super.key});

  @override
  State<VoiceSOSScreen> createState() => _VoiceSOSScreenState();
}

class _VoiceSOSScreenState extends State<VoiceSOSScreen> {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  String _spokenText = "Tap the mic and say: help me / emergency / save me";

  Future<void> _listen() async {
    bool available = await _speech.initialize();

    if (available) {
      setState(() => _isListening = true);

      _speech.listen(
        onResult: (result) async {
          setState(() {
            _spokenText = result.recognizedWords.toLowerCase();
          });

          if (_spokenText.contains("help me") ||
              _spokenText.contains("emergency") ||
              _spokenText.contains("save me")) {
            await SOSService().sendSOS();

            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("🚨 Voice SOS Triggered!")),
              );
            }

            _speech.stop();
            setState(() => _isListening = false);
          }
        },
      );
    }
  }

  void _stopListening() {
    _speech.stop();
    setState(() => _isListening = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Voice SOS")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.mic, size: 80, color: Colors.red),
            const SizedBox(height: 20),
            Text(
              _spokenText,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: _isListening ? _stopListening : _listen,
              icon: Icon(_isListening ? Icons.stop : Icons.mic),
              label: Text(_isListening ? "Stop Listening" : "Start Listening"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
