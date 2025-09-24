import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:tala/AppModel.dart';
import 'package:tala/Const.dart';

class AppDAO {
  Future<Database> initializeDB() async {
    final database = openDatabase(
      // Set the path to the database. Note: Using the `join` function from the
      // `path` package is best practice to ensure the path is correctly
      // constructed for each platform.
      join(await getDatabasesPath(), 'users_database.db'),
      onCreate: (db, version) async {
        // Run the CREATE TABLE statement on the database.
        await db.execute(
          'CREATE TABLE apps(id INTEGER PRIMARY KEY,nextRound INTEGER, users Text, user1 TEXT,user2 TEXT,user3 TEXT,user4 TEXT, settings TEXT,date TEXT,sum TEXT)',
        );
      },
      // Set the version. This executes the onCreate function and provides a
      // path to perform database upgrades and downgrades.
      version: 1,
    );
    return database;
  }

  // Define a function that inserts dogs into the database
  Future<void> insertApp(AppModel appModel) async {
    // Get a reference to the database.
    final db = await initializeDB();

    // Insert the Dog into the correct table. You might also specify the
    // `conflictAlgorithm` to use in case the same dog is inserted twice.
    //
    // In this case, replace any previous data.
    await db.insert(
      'apps',
      appModel.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<AppModel?> getApp(int id) async{
    final db = await initializeDB();
    final List<Map<String, dynamic>> maps = await db.query('apps', where: 'id = ?', whereArgs: [id]);
    if(maps.length==0)
      return null;
    // Convert the List<Map<String, dynamic> into a List<Dog>.
    var list = List.generate(maps.length, (i) {
      return AppModel( maps[i]['id'], maps[i]['nextRound'], maps[i]['users'],  maps[i]['user1'],  maps[i]['user2'],  maps[i]['user3'],  maps[i]['user4'], DEFAULT_SETTINGS,maps[i]['date'],maps[i]['sum']);
    });
    return list[0];
  }

  Future<void> changeName(String val,int appId) async {
    // Get a reference to the database.
    final db = await initializeDB();
    await db.rawUpdate("UPDATE apps SET users = ? WHERE id = ? ", [val,appId]);
  }

  Future<void> changeVal(String val,String col, int appId) async {
    // Get a reference to the database.
    final db = await initializeDB();
    await db.rawUpdate("UPDATE apps SET "+col+" = ? WHERE id = ? ", [val,appId]);
  }

  Future<void> updateSum (AppModel app) async {
    final db = await initializeDB();
    await db.rawUpdate("UPDATE apps SET date = ?, sum=? WHERE id = ? ", [app.date,app.sum,app.id]);
  }

  Future<void> saveApp(String? user1,String? user2,String? user3,String? user4, int appId) async {
    // Get a reference to the database.
    final db = await initializeDB();
    await db.rawUpdate("UPDATE apps SET user1 = ?,user2=?,user3=?,user4=? WHERE id = ? ", [user1,user2,user3,user4,appId]);
  }


  Future<void> deleteData(int appId) async {
    // Get a reference to the database.
    final db = await initializeDB();
    await db.rawUpdate("UPDATE apps SET user1 = ?,user2=?,user3=?,user4=?, nextRound=? WHERE id = ? ", ['','','','',appId,1]);
  }

  Future<void> deleteAll() async {
    // Get a reference to the database.
    final db = await initializeDB();
    await db.delete('apps');
  }



  Future<List<AppModel>> getAllApp() async {
    final db = await initializeDB();
    final List<Map<String,dynamic>> maps= await db.query('apps');
    return List.generate(maps.length,(i){
            return AppModel(maps[i]['id'],maps[i]['nextRound'],maps[i]['users'],maps[i]['user1'], maps[i]['user2'], maps[i]['user3'], maps[i]['user4'], DEFAULT_SETTINGS,maps[i]['date'],maps[i]['sum']);
    });

  }

}
