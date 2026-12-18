import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movies/details.dart';
import 'package:movies/main.dart';

void main() {
  testWidgets('Une clé manquante est signalée', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Films()));
    expect(find.textContaining('TMDB_API_KEY'), findsOneWidget);
  });

  testWidgets('La fiche affiche le titre et le résumé sans affiche', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Details(film: {'title': 'Exemple', 'overview': 'Un résumé.'}),
      ),
    );
    expect(find.text('Exemple'), findsOneWidget);
    expect(find.text('Un résumé.'), findsOneWidget);
    expect(find.byIcon(Icons.movie_outlined), findsOneWidget);
  });
}
