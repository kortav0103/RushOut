import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:rush_out/core/error/exceptions.dart';
import 'package:rush_out/data/datasources/local_database_datasource.dart';
import 'package:rush_out/data/models/daily_challenge_model.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  group('LocalDatabaseDataSource Tests (Mục 2.6)', () {
    test('throws CacheException instead of silently falling back to RAM when databaseFactory is unavailable', () async {
      final ds = LocalDatabaseDataSource(
        getDatabasesPathFn: () async => throw StateError('databaseFactory not initialized'),
      );

      await expectLater(
        ds.getAllLevelProgress(),
        throwsA(isA<CacheException>()),
      );
    });

    test('deduplicates concurrent openDatabase calls into a single SQLite initialization', () async {
      sqfliteFfiInit();
      int openCalls = 0;

      final ds = LocalDatabaseDataSource(
        getDatabasesPathFn: () async => inMemoryDatabasePath,
        openDatabaseFn: (
          path, {
          version,
          onCreate,
          onUpgrade,
        }) async {
          openCalls++;
          await Future<void>.delayed(const Duration(milliseconds: 25));
          return databaseFactoryFfi.openDatabase(
            path,
            options: OpenDatabaseOptions(
              version: version,
              onCreate: onCreate,
              onUpgrade: onUpgrade,
              singleInstance: false,
            ),
          );
        },
      );

      final results = await Future.wait([
        ds.getAllLevelProgress(),
        ds.getLevelProgress(1),
        ds.getCachedDailyChallenge('2026-11-16'),
      ]);

      expect(openCalls, 1);
      expect(results[0], isEmpty);
      expect(results[1], isNull);
      expect(results[2], isNull);
      await ds.close();
    });

    test('persists level progress and daily cache on disk via sqflite_common_ffi across instances', () async {
      sqfliteFfiInit();
      final tempDir = await Directory.systemTemp.createTemp('rush_out_db_test_');

      Future<Database> openFfiDb(
        String path, {
        int? version,
        OnDatabaseCreateFn? onCreate,
        OnDatabaseVersionChangeFn? onUpgrade,
      }) {
        return databaseFactoryFfi.openDatabase(
          path,
          options: OpenDatabaseOptions(
            version: version,
            onCreate: onCreate,
            onUpgrade: onUpgrade,
          ),
        );
      }

      try {
        final ds1 = LocalDatabaseDataSource(
          getDatabasesPathFn: () async => tempDir.path,
          openDatabaseFn: openFfiDb,
        );

        await ds1.upsertLevelProgress(
          levelId: 7,
          difficulty: 'easy',
          bestMoves: 6,
          stars: 3,
          isUnlocked: true,
        );
        await ds1.saveDailyChallengeCache(
          const DailyChallengeModel(
            dateKey: '2026-11-16',
            boardString: 'oooooo'
                'oooBoo'
                'AAoBoo'
                'oooooo'
                'oooooo'
                'oooooo',
            optimalMoves: 2,
            isCompleted: true,
            userMoves: 2,
            scoreSubmitted: true,
          ),
        );
        await ds1.close();

        // Re-open with a brand-new LocalDatabaseDataSource pointing to the same disk path
        final ds2 = LocalDatabaseDataSource(
          getDatabasesPathFn: () async => tempDir.path,
          openDatabaseFn: openFfiDb,
        );

        final progress = await ds2.getLevelProgress(7);
        expect(progress, isNotNull);
        expect(progress!['best_moves'], 6);
        expect(progress['stars'], 3);
        expect(progress['is_unlocked'], 1);

        final daily = await ds2.getCachedDailyChallenge('2026-11-16');
        expect(daily, isNotNull);
        expect(daily!.isCompleted, isTrue);
        expect(daily.userMoves, 2);
        expect(daily.scoreSubmitted, isTrue);

        await ds2.close();
      } finally {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      }
    });

    test('migrates legacy v5 database to v6 by dropping unused app_wallet table while preserving progress', () async {
      sqfliteFfiInit();
      final tempDir = await Directory.systemTemp.createTemp('rush_out_v6_mig_test_');
      final dbPath = '${tempDir.path}${Platform.pathSeparator}rush_out.db';

      Future<Database> openFfiDb(
        String path, {
        int? version,
        OnDatabaseCreateFn? onCreate,
        OnDatabaseVersionChangeFn? onUpgrade,
      }) {
        return databaseFactoryFfi.openDatabase(
          path,
          options: OpenDatabaseOptions(
            version: version,
            onCreate: onCreate,
            onUpgrade: onUpgrade,
          ),
        );
      }

      try {
        // Seed a legacy v5 database containing app_wallet and a level_progress row
        final legacyDb = await databaseFactoryFfi.openDatabase(
          dbPath,
          options: OpenDatabaseOptions(
            version: 5,
            onCreate: (db, version) async {
              await db.execute('''
                CREATE TABLE level_progress (
                  level_id INTEGER PRIMARY KEY,
                  difficulty TEXT,
                  best_moves INTEGER,
                  stars INTEGER,
                  is_unlocked INTEGER,
                  is_skipped INTEGER NOT NULL DEFAULT 0,
                  updated_at TEXT
                )
              ''');
              await db.execute('''
                CREATE TABLE daily_cache (
                  date_key TEXT PRIMARY KEY,
                  board_string TEXT NOT NULL,
                  optimal_moves INTEGER NOT NULL,
                  is_completed INTEGER NOT NULL DEFAULT 0,
                  user_moves INTEGER,
                  solved_board_string TEXT,
                  best_move_history TEXT,
                  score_submitted INTEGER NOT NULL DEFAULT 0,
                  submitted_moves INTEGER,
                  submitted_player_name TEXT
                )
              ''');
              await db.execute('''
                CREATE TABLE app_wallet (
                  wallet_key TEXT PRIMARY KEY,
                  int_value INTEGER NOT NULL
                )
              ''');
              await db.execute('''
                CREATE TABLE in_progress_levels (
                  level_id INTEGER PRIMARY KEY,
                  board_string TEXT NOT NULL,
                  move_count INTEGER NOT NULL,
                  move_history TEXT NOT NULL,
                  updated_at TEXT
                )
              ''');
              await db.insert('app_wallet', {
                'wallet_key': 'remaining_hints',
                'int_value': 5,
              });
              await db.insert('level_progress', {
                'level_id': 3,
                'difficulty': 'easy',
                'best_moves': 7,
                'stars': 3,
                'is_unlocked': 1,
                'is_skipped': 0,
              });
            },
          ),
        );
        await legacyDb.close();

        // Open with v6 LocalDatabaseDataSource -> triggers onUpgrade
        final ds = LocalDatabaseDataSource(
          getDatabasesPathFn: () async => tempDir.path,
          openDatabaseFn: openFfiDb,
        );
        final progress = await ds.getLevelProgress(3);
        expect(progress, isNotNull);
        expect(progress!['stars'], 3);

        final db = await ds.database;
        final walletTables = await db.rawQuery(
          "SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'app_wallet'",
        );
        expect(walletTables, isEmpty);
        await ds.close();
      } finally {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      }
    });
  });
}
