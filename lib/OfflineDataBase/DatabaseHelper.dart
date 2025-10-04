import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../ApiIntegrationHealthScreen/ModelClass.dart';

class DataBaseHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), "news.db");
    print("Database path: $path");
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        print("Creating articles table");
        await db.execute('''
          CREATE TABLE articles(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              sourceId TEXT,
              sourceName TEXT,
              author TEXT,
              title TEXT,
              description TEXT,
              url TEXT,
              urlToImage TEXT,
              publishedAt TEXT,
              content TEXT,
              localImagePath TEXT
          )
        ''');
      },
    );
  }

  // Insert Data
  Future<int> insertArticle(Article article) async {
    final db = await database;
    int result = await db.insert(
      "articles",
      article.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    print("Inserted article with ID: $result, Title: ${article.title}");
    return result;
  }

  // Get all articles (raw maps)
  Future<List<Map<String, dynamic>>> getArticles() async {
    final db = await database;
    final articles = await db.query("articles");
    print("Retrieved ${articles.length} articles from database");
    return articles;
  }

  // ✅ Get all articles as List<Article>
  Future<List<Article>> getArticlesList() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query("articles");

    return List.generate(maps.length, (i) {
      return Article(
        source: Source(id: maps[i]['sourceId'], name: maps[i]['sourceName']),
        author: maps[i]['author'],
        title: maps[i]['title'],
        description: maps[i]['description'],
        url: maps[i]['url'],
        urlToImage: maps[i]['urlToImage'],
        publishedAt: maps[i]['publishedAt'],
        content: maps[i]['content'],
        localImagePath: maps[i]['localImagePath']
      );
    });
  }
}
