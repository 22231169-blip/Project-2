import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/session_service.dart';
import '../widgets/app_button.dart';
import '../widgets/app_text_field.dart';
import 'dashboard_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'student@test.com');
  final _passwordController = TextEditingController(text: '123456');
  bool _loading = false;

  void login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
    });

    final user = await ApiService.login(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );

    setState(() {
      _loading = false;
    });

    if (!mounted) return;

    if (user != null) {
      await SessionService.saveUser(user);
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => DashboardPage(user: user)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login failed. Check account or API URL.')),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UniServe Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Icon(Icons.school, size: 80, color: Color(0xff1976d2)),
                const SizedBox(height: 10),
                const Text(
                  'Smart University Student Services',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Student requests and admin follow-up workflow',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 25),
                AppTextField(controller: _emailController, label: 'Email', icon: Icons.email),
                const SizedBox(height: 14),
                AppTextField(controller: _passwordController, label: 'Password', icon: Icons.lock, password: true),
                const SizedBox(height: 20),
                _loading ? const CircularProgressIndicator() : AppButton(text: 'Login', icon: Icons.login, onPressed: login),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => const RegisterPage()));
                  },
                  icon: const Icon(Icons.person_add),
                  label: const Text('Create New Student Account'),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Test accounts:\nstudent@test.com / 123456\nadmin@test.com / 123456',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
