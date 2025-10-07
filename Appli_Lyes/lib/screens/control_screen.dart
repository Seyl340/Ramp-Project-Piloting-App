import 'package:flutter/material.dart';
import '../widgets/common/gradient_background.dart';
import '../services/bluetooth_service.dart';

class ControlScreen extends StatefulWidget {
  const ControlScreen({super.key});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  final BluetoothService _bluetoothService = BluetoothService();
  double _verticalAngle = 45; // Angle vertical initial à 45 degrés
  double _horizontalAngle = 0; // Angle horizontal initial à 0 degrés
  String _lastCommand = '';

  void _sendCommand(String command, String value) {
    final fullCommand = '$command:$value';
    setState(() => _lastCommand = fullCommand);
    _bluetoothService.sendCommand(fullCommand);
  }

  void _resetPosition() {
    setState(() {
      _verticalAngle = 45;
      _horizontalAngle = 0;
    });
    // Envoyer les commandes de réinitialisation
    _sendCommand('VERTICAL', '45');
    _sendCommand('HORIZONTAL', '0');
  }

  void _adjustAngle(String direction) {
    const step = 5.0;
    switch (direction) {
      case 'UP':
        if (_verticalAngle < 90) {
          setState(() => _verticalAngle += step);
          _sendCommand('VERTICAL', _verticalAngle.toString());
        }
        break;
      case 'DOWN':
        if (_verticalAngle > 0) {
          setState(() => _verticalAngle -= step);
          _sendCommand('VERTICAL', _verticalAngle.toString());
        }
        break;
      case 'LEFT':
        if (_horizontalAngle > -45) {
          setState(() => _horizontalAngle -= step);
          _sendCommand('HORIZONTAL', _horizontalAngle.toString());
        }
        break;
      case 'RIGHT':
        if (_horizontalAngle < 45) {
          setState(() => _horizontalAngle += step);
          _sendCommand('HORIZONTAL', _horizontalAngle.toString());
        }
        break;
    }
  }

  Widget _buildDirectionalPad() {
    return Card(
      color: Colors.white.withAlpha(51),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Contrôle Rapide',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 60),
                _buildDirectionalButton(Icons.keyboard_arrow_up, 'UP'),
                const SizedBox(width: 60),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDirectionalButton(Icons.keyboard_arrow_left, 'LEFT'),
                const SizedBox(width: 60),
                _buildDirectionalButton(Icons.keyboard_arrow_right, 'RIGHT'),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 60),
                _buildDirectionalButton(Icons.keyboard_arrow_down, 'DOWN'),
                const SizedBox(width: 60),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDirectionalButton(IconData icon, String direction) {
    return ElevatedButton(
      onPressed: () => _adjustAngle(direction),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white.withAlpha(51),
        padding: const EdgeInsets.all(16),
        shape: const CircleBorder(),
      ),
      child: Icon(icon, color: Colors.white, size: 32),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Contrôle de la Rampe',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // Bouton de réinitialisation dans la barre d'applications
          IconButton(
            icon: const Icon(Icons.restart_alt, color: Colors.white),
            onPressed: _resetPosition,
            tooltip: 'Position initiale',
          ),
        ],
      ),
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Informations sur les angles actuels
                Card(
                  color: Colors.white.withAlpha(51),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Position Actuelle',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            // Bouton de réinitialisation à côté du titre
                            TextButton.icon(
                              onPressed: _resetPosition,
                              icon: const Icon(Icons.restart_alt, color: Colors.white70),
                              label: const Text(
                                'Réinitialiser',
                                style: TextStyle(color: Colors.white70),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Angle Vertical: ${_verticalAngle.round()}°',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Angle Horizontal: ${_horizontalAngle.round()}°',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Contrôle de l'angle vertical
                Card(
                  color: Colors.white.withAlpha(51),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Text(
                          'Angle Vertical',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () {
                                if (_verticalAngle > 0) {
                                  setState(() => _verticalAngle -= 5);
                                  _sendCommand('VERTICAL', _verticalAngle.toString());
                                }
                              },
                              icon: const Icon(Icons.remove_circle_outline, color: Colors.white),
                            ),
                            Expanded(
                              child: Slider(
                                value: _verticalAngle,
                                min: 0,
                                max: 90,
                                divisions: 18,
                                label: '${_verticalAngle.round()}°',
                                onChanged: (value) {
                                  setState(() => _verticalAngle = value);
                                  _sendCommand('VERTICAL', value.round().toString());
                                },
                                activeColor: Colors.white,
                                inactiveColor: Colors.white24,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                if (_verticalAngle < 90) {
                                  setState(() => _verticalAngle += 5);
                                  _sendCommand('VERTICAL', _verticalAngle.toString());
                                }
                              },
                              icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Contrôle de l'angle horizontal
                Card(
                  color: Colors.white.withAlpha(51),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Text(
                          'Angle Horizontal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () {
                                if (_horizontalAngle > -45) {
                                  setState(() => _horizontalAngle -= 5);
                                  _sendCommand('HORIZONTAL', _horizontalAngle.toString());
                                }
                              },
                              icon: const Icon(Icons.remove_circle_outline, color: Colors.white),
                            ),
                            Expanded(
                              child: Slider(
                                value: _horizontalAngle,
                                min: -45,
                                max: 45,
                                divisions: 18,
                                label: '${_horizontalAngle.round()}°',
                                onChanged: (value) {
                                  setState(() => _horizontalAngle = value);
                                  _sendCommand('HORIZONTAL', value.round().toString());
                                },
                                activeColor: Colors.white,
                                inactiveColor: Colors.white24,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                if (_horizontalAngle < 45) {
                                  setState(() => _horizontalAngle += 5);
                                  _sendCommand('HORIZONTAL', _horizontalAngle.toString());
                                }
                              },
                              icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const Spacer(),
                _buildDirectionalPad(),
                const SizedBox(height: 16),

                // Dernière commande envoyée
                if (_lastCommand.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: Text(
                      'Dernière commande : $_lastCommand',
                      style: const TextStyle(color: Colors.white70),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 