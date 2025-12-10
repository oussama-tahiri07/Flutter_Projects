import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'dao/produit_dao.dart';
import 'data/base.dart';
import 'produit_details.dart';

class ProduitBox extends StatelessWidget {
  final Produit produit;
  final ProduitDAO produitDAO;

  const ProduitBox({
    super.key,
    required this.produit,
    required this.produitDAO,
  });

  void _openDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProduitDetails(produit: produit),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // photo peut être null => on gère proprement
    final String? photoPath = produit.photo;
    final bool hasPhoto = photoPath != null && photoPath.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Slidable(
        endActionPane: ActionPane(
          motion: const StretchMotion(),
          children: [
            SlidableAction(
              onPressed: (_) => produitDAO.deleteProduitById(produit.id),
              icon: Icons.delete,
              backgroundColor: Colors.red,
              borderRadius: BorderRadius.circular(45),
            ),
          ],
        ),
        child: InkWell(
          onTap: () => _openDetails(context),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.yellow,
              borderRadius: BorderRadius.circular(45),
            ),
            height: 120,
            child: Row(
              children: [
                const SizedBox(width: 10),
                Center(
                  child: hasPhoto
                      ? Image.file(
                          File(photoPath!), // ici c’est sûr qu’il n’est pas null
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        )
                      : const SizedBox(
                          width: 100,
                          height: 100,
                        ),
                ),
                const SizedBox(width: 10),
                Text(
                  produit.libelle,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
