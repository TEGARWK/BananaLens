import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fruitlens/data/models/recipe.dart';
import 'package:fruitlens/data/models/scan_result.dart';
import 'package:fruitlens/data/repositories/history_repository.dart';
import 'package:fruitlens/data/repositories/recipe_repository.dart';
import 'package:fruitlens/data/sources/app_database.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('SQLite FFI opens schema v5 and preserves records on reopen', () async {
    sqfliteFfiInit();
    final directory = await Directory.systemTemp.createTemp(
      'BananaLens uji é ',
    );
    addTearDown(() => directory.delete(recursive: true));

    AppDatabase openDatabase() => AppDatabase(
      factory: databaseFactoryFfi,
      databaseDirectory: () async => directory.path,
    );

    final storage = openDatabase();
    final databases = await Future.wait([storage.database, storage.database]);
    final db = databases.first;
    try {
      expect(databases.last, same(db));
      expect(await db.getVersion(), AppDatabase.currentVersion);

      final history = SqfliteHistoryRepository(appDatabase: storage);
      final saved = await history.insert(
        ScanResult(
          userId: 'qa-local',
          imagePath: 'uji foto é.png',
          fruitLabel: 'banana',
          ripenessLabel: 'ripe',
          confidence: 0.91,
          createdAt: DateTime.utc(2026, 12, 7),
        ),
      );
      await history.toggleFavorite(saved.id!, true);
    } finally {
      await db.close();
    }

    final reopened = openDatabase();
    final reopenedDb = await reopened.database;
    try {
      final history = SqfliteHistoryRepository(appDatabase: reopened);
      final stored = (await history.getAll(userId: 'qa-local')).single;
      expect(stored.ripenessLabel, 'ripe');
      expect(stored.imagePath, 'uji foto é.png');
      expect(stored.isFavorite, isTrue);

      final recipes = SqfliteRecipeRepository(appDatabase: reopened);
      expect(
        await recipes.getReviewedByFruitAndBucket(
          'banana',
          RipenessBucket.ripe,
        ),
        isNotEmpty,
      );
      await history.delete(stored.id!);
      expect(await history.getAll(userId: 'qa-local'), isEmpty);
    } finally {
      await reopenedDb.close();
    }
  });
}
