import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/session_service.dart';
import '../widgets/app_button.dart';
import '../widgets/app_text_field.dart';
import 'dashboard_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _loading = false;

  void register() async {
    if (!_formKey.currentState!.validate()) return;

    if (_passwordController.text.trim() != _confirmController.text.trim()) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }

    setState(() {
      _loading = true;
    });

    final result = await ApiService.register(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );

    setState(() {
      _loading = false;
    });

    if (!mounted) return;

    if (result.user != null) {
      await SessionService.saveUser(result.user!);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result.message)));
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => DashboardPage(user: result.user!)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result.message)));
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Student Account')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.person_add, size: 75, color: Color(0xff1976d2)),
                const SizedBox(height: 10),
                const Text('New Student Registration', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Create an account to submit university service requests', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
                const SizedBox(height: 22),
                AppTextField(controller: _nameController, label: 'Full Name', icon: Icons.person),
                const SizedBox(height: 14),
                AppTextField(controller: _emailController, label: 'Email', icon: Icons.email),
                const SizedBox(height: 14),
                AppTextField(controller: _passwordController, label: 'Password', icon: Icons.lock, password: true),
                const SizedBox(height: 14),
                AppTextField(controller: _confirmController, label: 'Confirm Password', icon: Icons.lock_outline, password: true),
                const SizedBox(height: 20),
                _loading ? const Center(child: CircularProgressIndicator()) : AppButton(text: 'Register', icon: Icons.app_registration, onPressed: register),
                const SizedBox(height: 12),
                TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Already have an account? Login')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
