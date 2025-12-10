import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'model/produit.dart';
import 'produit_details.dart';

class ProduitBox extends StatelessWidget {
  final Produit produit;
  final bool selProduit;
  final VoidCallback delProduit;
  final ValueChanged<bool?>? onChanged;

  const ProduitBox({
    super.key,
    required this.produit,
    required this.selProduit,
    required this.delProduit,
    required this.onChanged,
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
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: InkWell(
        onTap: () => _openDetails(context),
        child: Slidable(
          endActionPane: ActionPane(
            motion: const StretchMotion(),
            children: [
              SlidableAction(
                onPressed: (_) => delProduit(),
                icon: Icons.delete,
                backgroundColor: Colors.red,
                borderRadius: BorderRadius.circular(45),
              ),
            ],
          ),
          child: Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.yellow,
              borderRadius: BorderRadius.circular(45),
            ),
            child: Row(
              children: [
                Checkbox(
                  value: selProduit,
                  onChanged: onChanged,
                ),
                Center(
                  child: produit.photo != null &&
                          produit.photo!.isNotEmpty
                      ? Image.file(
                          File(produit.photo!),
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        )
                      : const SizedBox(
                          width: 50,
                          height: 50,
                        ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    produit.libelle ?? '',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
