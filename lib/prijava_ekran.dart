import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PrijavaEkran extends StatefulWidget {
  const PrijavaEkran({super.key});

  @override
  State<PrijavaEkran> createState() => _PrijavaEkranState();
}

class _PrijavaEkranState extends State<PrijavaEkran> {
  final _email = TextEditingController();
  final _lozinka = TextEditingController();

  bool _ucitavanje = false;

  @override
  void dispose() {
    _email.dispose();
    _lozinka.dispose();
    super.dispose();
  }

  Future<void> _prijava() async {
    setState(() => _ucitavanje = true);

    try {
      await Supabase.instance.client.auth.signInWithPassword(
        email: _email.text.trim(),
        password: _lozinka.text,
      );
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    } finally {
      if (mounted) setState(() => _ucitavanje = false);
    }
  }

  Future<void> _registracija() async {
    setState(() => _ucitavanje = true);

    try {
      await Supabase.instance.client.auth.signUp(
        email: _email.text.trim(),
        password: _lozinka.text,
      );

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Registracija uspješna!')));
      }
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    } finally {
      if (mounted) setState(() => _ucitavanje = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prijava')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.account_circle, size: 80),
              const SizedBox(height: 24),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _lozinka,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Lozinka',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _ucitavanje ? null : _prijava,
                  child: const Text('Prijava'),
                ),
              ),
              TextButton(
                onPressed: _ucitavanje ? null : _registracija,
                child: const Text('Registracija'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
