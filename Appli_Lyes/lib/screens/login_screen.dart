import 'package:flutter/material.dart';
import '../services/bluetooth_service.dart';
import '../widgets/common/gradient_background.dart';
import 'control_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final BluetoothService _bluetoothService = BluetoothService();
  bool _isScanning = false;
  String _status = '';

  Future<void> _startScan() async {
    if (_isScanning) return;

    setState(() {
      _isScanning = true;
      _status = 'Recherche de périphériques...';
    });

    try {
      final devices = await _bluetoothService.startScan(context);
      if (devices.isEmpty) {
        setState(() {
          _status = 'Aucun périphérique trouvé';
        });
      } else {
        final success = await _bluetoothService.connectToDevice(devices.first);
        if (success) {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ControlScreen()),
            );
          }
        } else {
          setState(() {
            _status = 'Échec de la connexion';
          });
        }
      }
    } catch (e) {
      setState(() {
        _status = 'Erreur: $e';
      });
    } finally {
      setState(() {
        _isScanning = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: GradientBackground(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Connexion',
                style: TextStyle(
                  fontSize: 32,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              if (_isScanning)
                const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                )
              else
                ElevatedButton(
                  onPressed: _startScan,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withAlpha(51),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Rechercher un périphérique',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                _status,
                style: TextStyle(
                  color: _status.contains('Erreur')
                      ? Colors.red[300]
                      : Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
