import 'package:sembast_web/sembast_web.dart';

class DatabaseService {
  static DatabaseService? _instance;
  static Database? _database;

  DatabaseService._();

  static DatabaseService get instance {
    _instance ??= DatabaseService._();
    return _instance!;
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    // For web, use sembast_web
    final factory = databaseFactoryWeb;
    return await factory.openDatabase('hacker_news.db');
  }

  // Store for stories
  final _storiesStore = intMapStoreFactory.store('stories');
  final _commentsStore = intMapStoreFactory.store('comments');

  // Save story
  Future<void> saveStory(Map<String, dynamic> story) async {
    final db = await database;
    await _storiesStore.record(story['id'] as int).put(db, story);
  }

  // Get story
  Future<Map<String, dynamic>?> getStory(int id) async {
    final db = await database;
    return await _storiesStore.record(id).get(db);
  }

  // Save multiple stories
  Future<void> saveStories(List<Map<String, dynamic>> stories) async {
    final db = await database;
    await db.transaction((txn) async {
      for (var story in stories) {
        await _storiesStore.record(story['id'] as int).put(txn, story);
      }
    });
  }

  // Get all stories of a type
  Future<List<Map<String, dynamic>>> getStoriesByType(String type) async {
    final db = await database;
    final finder = Finder(
      filter: Filter.equals('type', type),
      sortOrders: [SortOrder('time', false)],
    );
    final records = await _storiesStore.find(db, finder: finder);
    return records.map((record) => record.value).toList();
  }

  // Save comment
  Future<void> saveComment(Map<String, dynamic> comment) async {
    final db = await database;
    await _commentsStore.record(comment['id'] as int).put(db, comment);
  }

  // Get comments by IDs
  Future<List<Map<String, dynamic>>> getComments(List<int> ids) async {
    final db = await database;
    final records = await _commentsStore.records(ids).get(db);
    return records.whereType<Map<String, dynamic>>().toList();
  }

  // Clear all data
  Future<void> clearAll() async {
    final db = await database;
    await _storiesStore.delete(db);
    await _commentsStore.delete(db);
  }
}
