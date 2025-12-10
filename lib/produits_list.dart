import 'package:flutter/material.dart';

import 'model/produit.dart';
import 'produit_box.dart';
import 'add_produit_form.dart';

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  final List<Produit> _liste = [];
  final List<bool> _selection = [];

  // changement de sélection
  void _changeSelected(bool? value, int index) {
    setState(() {
      _selection[index] = value ?? false;
    });
  }

  void _delProduit(int index) {
    setState(() {
      _liste.removeAt(index);
      _selection.removeAt(index);
    });
  }

  void _delSelection() {
    setState(() {
      for (int i = _selection.length - 1; i >= 0; i--) {
        if (_selection[i]) {
          _selection.removeAt(i);
          _liste.removeAt(i);
        }
      }
    });
  }

  // appelée par le formulaire quand on enregistre
  void _saveProduit(Produit produit) {
    setState(() {
      _liste.add(produit);
      _selection.add(false);
    });
  }

  // ouvrir la page de formulaire
  void _openAddProduitForm() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddProduitForm(onSubmit: _saveProduit),
      ),
    );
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
      body: _liste.isEmpty
          ? const Center(
              child: Text('Aucun produit. Cliquez sur + pour ajouter.'),
            )
          : ListView.builder(
              itemCount: _liste.length,
              itemBuilder: (context, index) {
                return ProduitBox(
                  produit: _liste[index],
                  selProduit: _selection[index],
                  onChanged: (value) => _changeSelected(value, index),
                  delProduit: () => _delProduit(index),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddProduitForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}
