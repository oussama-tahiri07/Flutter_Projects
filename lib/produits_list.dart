import 'package:flutter/material.dart';

import 'dao/produit_dao.dart';
import 'data/base.dart';
import 'add_produit_form.dart';
import 'produit_box.dart';

class ProduitsList extends StatelessWidget {
  final ProduitDAO produitDAO;

  const ProduitsList({super.key, required this.produitDAO});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des produits'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddProduitForm(produitDAO: produitDAO),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<Produit>>(
        stream: produitDAO.getProduits(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: Text('Aucun produit n’est disponible.'),
            );
          }

          final liste = snapshot.data!;

          if (liste.isEmpty) {
            return const Center(
              child: Text('Aucun produit. Cliquez sur + pour ajouter.'),
            );
          }

          return ListView.builder(
            itemCount: liste.length,
            itemBuilder: (context, index) {
              final produit = liste[index];
              return ProduitBox(
                produit: produit,
                produitDAO: produitDAO,
              );
            },
          );
        },
      ),
    );
  }
}
