import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import '../services/auth_service.dart';
import '../../../main.dart'; // Import MainNavigation

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  final LocalAuthentication _localAuth = LocalAuthentication();
  bool _isLoading = false;

  void _login() async {
    setState(() => _isLoading = true);
    bool success = await _authService.login(
      _usernameController.text, 
      _passwordController.text
    );
    setState(() => _isLoading = false);

    if (success) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const MainNavigation())
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Username atau Password salah!"))
      );
    }
  }

  void _biometricLogin() async {
    try {
      bool canCheckBiometrics = await _localAuth.canCheckBiometrics;
      if (!canCheckBiometrics) return;

      bool didAuthenticate = await _localAuth.authenticate(
        localizedReason: 'Scan sidik jari / wajah untuk masuk',
        options: const AuthenticationOptions(biometricOnly: true),
      );

      if (didAuthenticate) {
        // Asumsi jika biometrik sukses, langsung masuk (idealnya bind dengan token sesi)
        if (!mounted) return;
        Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const MainNavigation())
        );
      }
    } catch (e) {
      debugPrint("Biometric error: $e");
    }
  }

  void _register() async {
    // Sederhananya, langsung panggil fungsi register dari service
    bool success = await _authService.register(
      _usernameController.text, 
      _passwordController.text
    );
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Registrasi berhasil! Silakan Login."))
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.lock_person, size: 80, color: Colors.teal),
              const SizedBox(height: 20),
              const Text("Selamat Datang!", textAlign: TextAlign.center, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(labelText: 'Username', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 24),
              _isLoading 
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                    child: const Text("LOGIN"),
                  ),
              TextButton(
                onPressed: _register,
                child: const Text("Belum punya akun? Register"),
              ),
              const Divider(),
              IconButton(
                iconSize: 50,
                icon: const Icon(Icons.fingerprint, color: Colors.teal),
                onPressed: _biometricLogin,
              ),
              const Text("Login dengan Biometrik", textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}