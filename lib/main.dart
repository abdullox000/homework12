import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: VolumeScreen());
  }
}

class VolumeScreen extends StatefulWidget {
  const VolumeScreen({super.key});

  @override
  State<VolumeScreen> createState() => _VolumeScreenState();
}

class _VolumeScreenState extends State<VolumeScreen> {
  static const volumeChannel = MethodChannel('samples.flutter.dev/volume');
  static const vibrationChannel = MethodChannel('samples.flutter.dev/vibration');

  String _volumeLevel = '';

  Future<void> _getVolumeLevel({bool vibrate = false}) async {
    try {
      final int result = await volumeChannel.invokeMethod('getVolumeLevel');
      setState(() {
        _volumeLevel = '$result %';
      });

      if (vibrate) {
        await vibrationChannel.invokeMethod('vibrate');
      }
    } on PlatformException catch (e) {
      setState(() {
        _volumeLevel = "error: '${e.message}'.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ovoz balandligi va vibratsya")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Hozirgi ovoz balandligi: $_volumeLevel"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _getVolumeLevel(),
              child: const Text("ovozni balandligini bilish"),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => _getVolumeLevel(vibrate: true),
              child: const Text("vibratsiya berish"),
            ),
          ],
        ),
      ),
    );
  }
}
