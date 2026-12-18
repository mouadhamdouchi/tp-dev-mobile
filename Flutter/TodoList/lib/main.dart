import 'package:flutter/material.dart';
import 'taches.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xff11695e)),
      home: const Connexion(),
    ),
  );
}

class Connexion extends StatefulWidget {
  const Connexion({super.key});

  @override
  State<Connexion> createState() => _ConnexionState();
}

class _ConnexionState extends State<Connexion> {
  final nom = TextEditingController();
  final motDePasse = TextEditingController();
  String erreur = '';

  void connecter() {
    final utilisateur = nom.text.trim();
    if (utilisateur.isEmpty || motDePasse.text.trim().length < 6) {
      setState(
        () => erreur =
            'Entrez un nom et un mot de passe de 6 caractères minimum.',
      );
      return;
    }
    setState(() => erreur = '');
    motDePasse.clear();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Taches(nom: utilisateur)),
    );
  }

  @override
  void dispose() {
    nom.dispose();
    motDePasse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Connexion',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: nom,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Nom',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: motDePasse,
                  obscureText: true,
                  onSubmitted: (_) => connecter(),
                  decoration: const InputDecoration(
                    labelText: 'Mot de passe',
                    helperText: '6 caractères minimum',
                    border: OutlineInputBorder(),
                  ),
                ),
                if (erreur.isNotEmpty)
                  Text(erreur, style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: connecter,
                  child: const Text('Se connecter'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
