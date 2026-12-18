import 'package:flutter/material.dart';

class Tache {
  String titre;
  bool terminee = false;

  Tache(this.titre);
}

class Taches extends StatefulWidget {
  final String nom;
  const Taches({super.key, required this.nom});

  @override
  State<Taches> createState() => _TachesState();
}

class _TachesState extends State<Taches> {
  final saisie = TextEditingController();
  final taches = <Tache>[];
  Tache? enEdition;

  void enregistrer() {
    final titre = saisie.text.trim();
    if (titre.isEmpty) return;
    setState(() {
      if (enEdition == null) {
        taches.add(Tache(titre));
      } else {
        enEdition!.titre = titre;
      }
      enEdition = null;
      saisie.clear();
    });
    FocusScope.of(context).unfocus();
  }

  void supprimer(Tache tache) {
    setState(() {
      taches.remove(tache);
      if (enEdition == tache) {
        enEdition = null;
        saisie.clear();
      }
    });
  }

  @override
  void dispose() {
    saisie.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xff11695e),
        foregroundColor: Colors.white,
        title: const Text('Mes tâches'),
        actions: [
          IconButton(
            tooltip: 'Déconnexion',
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bienvenue, ${widget.nom} !',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: saisie,
                onSubmitted: (_) => enregistrer(),
                decoration: InputDecoration(
                  labelText: enEdition == null
                      ? 'Nouvelle tâche'
                      : 'Modifier la tâche',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    tooltip: enEdition == null ? 'Ajouter' : 'Enregistrer',
                    onPressed: enregistrer,
                    icon: Icon(enEdition == null ? Icons.add : Icons.check),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (taches.isEmpty) const Text('Aucune tâche pour le moment.'),
              Expanded(
                child: ListView.builder(
                  itemCount: taches.length,
                  itemBuilder: (context, index) {
                    final tache = taches[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Checkbox(
                        value: tache.terminee,
                        onChanged: (valeur) =>
                            setState(() => tache.terminee = valeur!),
                      ),
                      title: Text(
                        tache.titre,
                        style: TextStyle(
                          decoration: tache.terminee
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Modifier',
                            icon: const Icon(Icons.edit_outlined),
                            onPressed: () => setState(() {
                              enEdition = tache;
                              saisie.text = tache.titre;
                            }),
                          ),
                          IconButton(
                            tooltip: 'Supprimer',
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Color(0xffad3541),
                            ),
                            onPressed: () => supprimer(tache),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
