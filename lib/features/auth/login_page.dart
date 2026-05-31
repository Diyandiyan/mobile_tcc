import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../home/home_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _auth = AuthService();
  bool _loading = false;

  void _handleLogin() async {
    setState(() => _loading = true);

    // Tangkap result dalam bentuk Map
    final result = await _auth.login(_email.text, _pass.text);
    setState(() => _loading = false);

    if (result['error'] == null) {
      // Ambil role dari result
      final String role = result['role'] ?? 'customer';

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage(role: role)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(result['error']!), backgroundColor: Colors.red));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.handyman_rounded,
                  size: 60, color: Color(0xFF1E88E5)),
              const SizedBox(height: 20),
              const Text("Selamat Datang",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const Text("Silakan login untuk memesan jasa servis",
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),
              TextField(
                  controller: _email,
                  decoration: const InputDecoration(
                      hintText: "Email",
                      prefixIcon: Icon(Icons.email_outlined))),
              const SizedBox(height: 16),
              TextField(
                  controller: _pass,
                  obscureText: true,
                  decoration: const InputDecoration(
                      hintText: "Password",
                      prefixIcon: Icon(Icons.lock_outline))),
              const SizedBox(height: 32),
              _loading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _handleLogin, child: const Text("MASUK")),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Belum punya akun?"),
                  TextButton(
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const RegisterPage())),
                      child: const Text("Daftar")),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
