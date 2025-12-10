import 'dart:io';

import 'package:flutter/material.dart';

import 'data/base.dart';

class ProduitDetails extends StatelessWidget {
  final Produit produit;

  const ProduitDetails({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    // photo est nullable -> on la gère proprement
    final String? photoPath = produit.photo;
    final bool hasPhoto = photoPath != null && photoPath.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          produit.libelle,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (hasPhoto)
                Image.file(
                  File(photoPath!), // ici on sait qu’elle n’est pas null
                  height: 160,
                  width: 160,
                  fit: BoxFit.cover,
                )
              else
                const SizedBox(
                  height: 160,
                  width: 160,
                ),
              const SizedBox(height: 16),
              Text(
                'Prix : ${produit.prix.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              Text(
                'Description : ${produit.description}',
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
