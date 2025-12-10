import 'package:flutter/material.dart';

import 'produit_box.dart';
import 'add_produit.dart';

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  final List<String> liste = ['1 Produit', '2 Produit', '3 Produit', '4 Produit', '5 Produit'];
  final List<bool> selection = [];
  final TextEditingController nomController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selection.addAll(List<bool>.filled(liste.length, false));
  }

  // Changement de l’état de sélection
  void _changeSelected(bool? value, int index) {
    setState(() {
      selection[index] = value ?? false;
    });
  }

  // Suppression d’un seul produit
  void _delProduit(int index) {
    setState(() {
      liste.removeAt(index);
      selection.removeAt(index);
    });
  }

  // Exercice : suppression de la sélection
  void _delSelection() {
    setState(() {
      for (int i = selection.length - 1; i >= 0; i--) {
        if (selection[i]) {
          selection.removeAt(i);
          liste.removeAt(i);
        }
      }
    });
  }

  // Affichage de la boîte de dialogue pour l’ajout
  void _addProduit() {
    nomController.clear();
    showDialog(
      context: context,
      builder: (context) {
        return AddProduit(
          nomController: nomController,
          onAdd: () {
            final nom = nomController.text.trim();
            if (nom.isNotEmpty) {
              setState(() {
                liste.add(nom);
                selection.add(false);
              });
            }
            Navigator.of(context).pop();
          },
          onCancel: () {
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  @override
  void dispose() {
    nomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des produits'),
        actions: [
          IconButton(
            tooltip: 'Supprimer la sélection',
            icon: const Icon(Icons.delete_sweep),
            onPressed: _delSelection,
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: liste.length,
        itemBuilder: (context, index) {
          return ProduitBox(
            nomProduit: liste[index],
            selProduit: selection[index],
            onChanged: (value) => _changeSelected(value, index),
            delProduit: () => _delProduit(index),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addProduit,
        child: const Icon(Icons.add),
      ),
    );
  }
}
