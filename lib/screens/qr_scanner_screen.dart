import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import '../utils/uri_parser.dart';
import '../services/secure_storage_service.dart';
import '../models/account_model.dart';
import 'home_screen.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  bool _isProcessing = false; // <-- Prevent multiple scan attempts

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan QR Code')),
      body: Stack(
        children: [
          MobileScanner(
            controller: MobileScannerController(
              facing: CameraFacing.back,
              torchEnabled: false,
            ),
            onDetect: (BarcodeCapture capture) async {
              if (_isProcessing) return; // <-- Prevent duplicates
              _isProcessing = true;

              final barcodes = capture.barcodes;
              final barcode = barcodes.first;
              final rawValue = barcode.rawValue;

              if (rawValue != null && rawValue.startsWith('otpauth://')) {
                final parsed = OTPAuthUri.parse(rawValue);

                if (parsed != null) {
                  final storage = Provider.of<SecureStorageService>(
                    context,
                    listen: false,
                  );

                  final newAccount = AccountModel(
                    issuer: parsed.issuer,
                    label: parsed.label,
                    secret: parsed.secret,
                  );

                  // Check for duplicate
                  final existing = storage.accounts;
                  if (!existing.any((a) => a.secret == parsed.secret)) {
                    await storage.addAccount(newAccount);
                  }

                  if (context.mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Invalid OTP QR code')),
                  );
                }
              }

              _isProcessing = false; // <-- Reset flag
            },
          ),
          Center(
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
