import 'package:drift/drift.dart';

import '../data/base.dart';

part 'produit_dao.g.dart';

@DriftAccessor(tables: [Produits])
class ProduitDAO extends DatabaseAccessor<ProduitsDatabase>
    with _$ProduitDAOMixin {
  ProduitDAO(ProduitsDatabase db) : super(db);

  // flux (stream) de tous les produits
  Stream<List<Produit>> getProduits() {
    return select(produits).watch();
  }

  // insertion
  Future<int> insertProduit(ProduitsCompanion produit) {
    return into(produits).insert(produit);
  }

  // suppression par id
  Future<void> deleteProduitById(int id) {
    return (delete(produits)..where((p) => p.id.equals(id))).go();
  }

  // récupérer un produit par id
  Future<Produit?> getProduitById(int id) {
    return (select(produits)..where((p) => p.id.equals(id))).getSingleOrNull();
  }
}
