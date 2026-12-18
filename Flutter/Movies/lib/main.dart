import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'details.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const Films(),
    ),
  );
}

class Films extends StatefulWidget {
  const Films({super.key});

  @override
  State<Films> createState() => _FilmsState();
}

class _FilmsState extends State<Films> {
  List films = [];
  String recherche = '';
  String message = 'Chargement des films…';

  @override
  void initState() {
    super.initState();
    chargerFilms();
  }

  Future<void> chargerFilms() async {
    const cle = String.fromEnvironment('TMDB_API_KEY');
    if (cle.isEmpty) {
      setState(() => message = 'Ajoutez votre clé TMDB_API_KEY au lancement.');
      return;
    }
    final url = Uri.https('api.themoviedb.org', '/3/movie/popular', {
      'api_key': cle,
      'language': 'fr-FR',
      'page': '1',
    });
    try {
      final reponse = await http.get(url).timeout(const Duration(seconds: 15));
      if (reponse.statusCode != 200) throw Exception('TMDB indisponible');
      final donnees = jsonDecode(utf8.decode(reponse.bodyBytes));
      if (!mounted) return;
      setState(() {
        films = donnees['results'];
        message = 'Aucun film disponible.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => message = 'Vérifiez la connexion et la clé TMDB.');
    }
  }

  @override
  Widget build(BuildContext context) {
    // La recherche porte sur la même page de films que dans le TP React.
    final resultats = films.where((film) {
      final String titre = film['title'];
      return titre.toLowerCase().contains(recherche);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Films populaires')),
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 16),
        child: films.isEmpty
            ? Center(child: Text(message))
            : Column(
                children: [
                  TextField(
                    decoration: const InputDecoration(
                      hintText: 'Rechercher un film',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (texte) =>
                        setState(() => recherche = texte.trim().toLowerCase()),
                  ),
                  const SizedBox(height: 16),
                  if (resultats.isEmpty) const Text('Aucun film trouvé.'),
                  Expanded(
                    child: GridView.builder(
                      itemCount: resultats.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.55,
                          ),
                      itemBuilder: (context, index) {
                        final film = resultats[index];
                        return Card(
                          margin: EdgeInsets.zero,
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Details(film: film),
                                ),
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: Affiche(chemin: film['poster_path']),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Text(
                                    film['title'],
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
