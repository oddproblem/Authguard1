import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class UnlockScreen extends StatefulWidget {
  final VoidCallback onUnlocked;

  const UnlockScreen({super.key, required this.onUnlocked});

  @override
  State<UnlockScreen> createState() => _UnlockScreenState();
}

class _UnlockScreenState extends State<UnlockScreen> {
  final LocalAuthentication auth = LocalAuthentication();
  bool _isAuthenticating = false;
  String _authStatus = "App Locked";

  @override
  void initState() {
    super.initState();
    _authenticate();
  }

  Future<void> _authenticate() async {
    setState(() {
      _isAuthenticating = true;
      _authStatus = "Authenticating...";
    });

    try {
      bool canAuth =
          await auth.canCheckBiometrics || await auth.isDeviceSupported();

      if (!canAuth) {
        setState(() {
          _authStatus =
              "Biometric authentication not supported on this device.";
        });
        return;
      }

      bool success = await auth.authenticate(
        localizedReason: 'Scan your fingerprint or face to continue',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (success) {
        widget.onUnlocked();
      } else {
        setState(() {
          _authStatus = "Authentication failed. Try again.";
        });
      }
    } catch (e) {
      setState(() {
        _authStatus = "Error: ${e.toString()}";
      });
    } finally {
      setState(() => _isAuthenticating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      // <-- Prevent system back button
      onWillPop: () async => false,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Unlock AuthGuard"),
          automaticallyImplyLeading: false, // <-- Remove back arrow
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline, size: 80, color: Colors.grey),
              const SizedBox(height: 24),
              Text(_authStatus, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                icon: const Icon(Icons.fingerprint),
                label: const Text("Authenticate"),
                onPressed: _isAuthenticating ? null : _authenticate,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
