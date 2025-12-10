import 'package:flutter/material.dart';

import 'data/base.dart';
import 'dao/produit_dao.dart';
import 'produits_list.dart';

void main() {
  final database = ProduitsDatabase();
  final produitDAO = ProduitDAO(database);

  runApp(MainApp(produitDAO: produitDAO));
}

class MainApp extends StatelessWidget {
  final ProduitDAO produitDAO;

  const MainApp({super.key, required this.produitDAO});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Produits Drift',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: ProduitsList(produitDAO: produitDAO),
    );
  }
}
