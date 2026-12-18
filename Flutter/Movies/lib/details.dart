import 'package:flutter/material.dart';

class Affiche extends StatelessWidget {
  final String? chemin;
  const Affiche({super.key, required this.chemin});

  @override
  Widget build(BuildContext context) {
    const absente = Center(child: Icon(Icons.movie_outlined, size: 48));
    if (chemin == null) return absente;
    return Image.network(
      'https://image.tmdb.org/t/p/w500$chemin',
      fit: BoxFit.cover,
      errorBuilder: (context, erreur, trace) => absente,
    );
  }
}

class Details extends StatelessWidget {
  final Map film;
  const Details({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    final String resume = film['overview'] ?? '';
    return Scaffold(
      appBar: AppBar(title: const Text('Détails du film')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: SizedBox(
                width: 230,
                height: 345,
                child: Affiche(chemin: film['poster_path']),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              film['title'],
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text(
              resume.isEmpty ? 'Résumé indisponible.' : resume,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
