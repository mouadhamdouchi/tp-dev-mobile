import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list/main.dart';

void main() {
  testWidgets('Connexion, gestion des tâches et déconnexion', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Connexion()));
    await tester.tap(find.text('Se connecter'));
    await tester.pump();
    expect(find.textContaining('Entrez un nom'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'Mouad');
    await tester.enterText(find.byType(TextField).last, 'exemple');
    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();
    expect(find.text('Bienvenue, Mouad !'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Réviser');
    await tester.tap(find.byTooltip('Ajouter'));
    await tester.pump();
    await tester.tap(find.byTooltip('Modifier'));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'Réviser Dart');
    await tester.tap(find.byTooltip('Enregistrer'));
    await tester.pump();
    expect(find.text('Réviser Dart'), findsOneWidget);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
    await tester.tap(find.byTooltip('Supprimer'));
    await tester.pump();
    expect(find.text('Aucune tâche pour le moment.'), findsOneWidget);
    await tester.tap(find.byTooltip('Déconnexion'));
    await tester.pumpAndSettle();
    expect(find.text('Connexion'), findsOneWidget);
  });
}
