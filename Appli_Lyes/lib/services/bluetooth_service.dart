import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class BluetoothService {
  static final BluetoothService _instance = BluetoothService._internal();
  factory BluetoothService() => _instance;
  BluetoothService._internal();

  // UUIDs pour le Bluetooth
  static const String SERVICE_UUID = "4fafc201-1fb5-459e-8fcc-c5c9c331914b";  // UUID personnalisé pour notre service
  static const String CHARACTERISTIC_UUID = "beb5483e-36e1-4688-b7f5-ea07361b26a8";  // UUID pour la caractéristique de contrôle

  BluetoothDevice? connectedDevice;
  BluetoothCharacteristic? controlCharacteristic;

  Future<bool> checkAndRequestPermissions(BuildContext context) async {
    // Vérifier si le Bluetooth est activé
    if (await FlutterBluePlus.adapterState.first != BluetoothAdapterState.on) {
      // Demander à l'utilisateur d'activer le Bluetooth
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Bluetooth désactivé'),
            content: const Text('Le Bluetooth est nécessaire pour contrôler la rampe. Voulez-vous l\'activer ?'),
            actions: <Widget>[
              TextButton(
                child: const Text('Non'),
                onPressed: () => Navigator.of(context).pop(false),
              ),
              TextButton(
                child: const Text('Oui'),
                onPressed: () async {
                  // Ouvrir les paramètres Bluetooth
                  await FlutterBluePlus.turnOn();
                  Navigator.of(context).pop(true);
                },
              ),
            ],
          );
        },
      );
    }

    // Vérifier et demander les permissions nécessaires
    Map<Permission, PermissionStatus> statuses = await [
      Permission.bluetooth,
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.location,
    ].request();

    // Vérifier si toutes les permissions sont accordées
    bool allGranted = statuses.values.every((status) => status.isGranted);
    
    if (!allGranted) {
      if (context.mounted) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Permissions requises'),
              content: const Text('Les permissions Bluetooth et de localisation sont nécessaires pour utiliser l\'application.'),
              actions: <Widget>[
                TextButton(
                  child: const Text('Ouvrir les paramètres'),
                  onPressed: () => openAppSettings(),
                ),
              ],
            );
          },
        );
      }
      return false;
    }

    return true;
  }

  Future<List<BluetoothDevice>> startScan(BuildContext context) async {
    List<BluetoothDevice> devices = [];
    
    // Vérifier les permissions avant de scanner
    if (!await checkAndRequestPermissions(context)) {
      return devices;
    }

    try {
      await FlutterBluePlus.startScan(
        timeout: const Duration(seconds: 4),
        withServices: [Guid(SERVICE_UUID)],
      );
      
      FlutterBluePlus.scanResults.listen((results) {
        for (ScanResult result in results) {
          if (!devices.contains(result.device)) {
            devices.add(result.device);
          }
        }
      });
    } catch (e) {
      debugPrint('Erreur de scan: $e');
    }
    
    return devices;
  }

  Future<bool> connectToDevice(BluetoothDevice device) async {
    try {
      await device.connect();
      connectedDevice = device;
      return true;
    } catch (e) {
      debugPrint('Erreur de connexion: $e');
      return false;
    }
  }

  Future<void> sendCommand(String command) async {
    if (controlCharacteristic != null) {
      try {
        await controlCharacteristic!.write(utf8.encode(command));
      } catch (e) {
        debugPrint('Erreur d\'envoi: $e');
      }
    }
  }

  Future<void> disconnect() async {
    if (connectedDevice != null) {
      await connectedDevice!.disconnect();
      connectedDevice = null;
      controlCharacteristic = null;
    }
  }
}
