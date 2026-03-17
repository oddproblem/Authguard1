import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;
  String message = '';

  Future<void> _signInWithEmail() async {
    setState(() => loading = true);
    try {
      final authRes = await Supabase.instance.client.auth.signInWithPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      if (authRes.user != null) {
        Navigator.pushReplacementNamed(context, '/unlock');
      }
    } on AuthException catch (e) {
      setState(() => message = e.message);
    } finally {
      setState(() => loading = false);
    }
  }

  Future<void> _signUpWithEmail() async {
    setState(() => loading = true);
    try {
      final authRes = await Supabase.instance.client.auth.signUp(
        email: emailController.text,
        password: passwordController.text,
      );
      setState(() => message = 'Check your email for confirmation.');
    } on AuthException catch (e) {
      setState(() => message = e.message);
    } finally {
      setState(() => loading = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    await Supabase.instance.client.auth.signInWithOAuth(
      Provider.google,
      redirectTo: 'com.example.authguard://login-callback',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text('AuthGuard Login', style: TextStyle(fontSize: 24)),
                const SizedBox(height: 20),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Password'),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: loading ? null : _signInWithEmail,
                  child: const Text('Login'),
                ),
                TextButton(
                  onPressed: loading ? null : _signUpWithEmail,
                  child: const Text('Register'),
                ),
                const Divider(),
                ElevatedButton.icon(
                  onPressed: _signInWithGoogle,
                  icon: const Icon(Icons.login),
                  label: const Text('Sign in with Google'),
                ),
                if (message.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(message, style: const TextStyle(color: Colors.red)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
