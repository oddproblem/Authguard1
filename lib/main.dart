import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'services/secure_storage_service.dart';
import 'services/remote_config_service.dart';
import 'screens/home_screen.dart';
import 'screens/qr_scanner_screen.dart';
import 'screens/unlock_screen.dart';
import 'screens/manual_entry_screen.dart';
import 'screens/disabled_screen.dart';
import 'screens/login_screen.dart';
import 'dart:async';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Initialize Supabase
  await Supabase.initialize(
    url: 'https://pkgwdojvmyupmabdotdm.supabase.co',
    anonKey: 'sb_publishable_ncl4En256-pq8VRMSN72yQ_mk-vM0qH',
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SecureStorageService()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AuthGuard',
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (_) => const RemoteCheckWrapper(),
        '/home': (_) => const HomeScreen(),
        '/scan': (_) => const QRScannerScreen(),
        '/manual': (_) => const ManualEntryScreen(),
        '/unlock': (_) => UnlockScreen(
              onUnlocked: () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  '/home',
                  (route) => false,
                );
              },
            ),
      },
    );
  }
}

class RemoteCheckWrapper extends StatefulWidget {
  const RemoteCheckWrapper({super.key});

  @override
  State<RemoteCheckWrapper> createState() => _RemoteCheckWrapperState();
}

class _RemoteCheckWrapperState extends State<RemoteCheckWrapper> {
  bool _loading = true;
  bool _enabled = true;
  String _message = "";
  StreamSubscription<AuthState>? _authSubscription;

  @override
  void initState() {
    super.initState();
    _fetchConfig();
    _listenToAuth();
  }

  void _listenToAuth() {
    _authSubscription = Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  Future<void> _fetchConfig() async {
    final config = await RemoteConfigService.fetchRemoteConfig();
    setState(() {
      _enabled = config['app_enabled'] ?? true;
      _message = config['message'] ?? "App is disabled.";
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!_enabled) {
      return DisabledScreen(message: _message);
    }

    // ✅ Supabase Session Check
    final session = Supabase.instance.client.auth.currentSession;

    if (session == null) {
      return const LoginScreen();
    }

    // ✅ Proceed to Unlock flow
    return UnlockScreen(
      onUnlocked: () {
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/home',
          (route) => false,
        );
      },
    );
  }
}
