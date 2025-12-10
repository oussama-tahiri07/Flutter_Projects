import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'base.g.dart';

class Produits extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get libelle => text()();
  TextColumn get description => text()();
  RealColumn get prix => real()();
  TextColumn get photo => text().nullable()();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'produits.db'));

    // DB native, en tâche de fond
    return NativeDatabase.createInBackground(file);
  });
}

@DriftDatabase(tables: [Produits])
class ProduitsDatabase extends _$ProduitsDatabase {
  ProduitsDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}
