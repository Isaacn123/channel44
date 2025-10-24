//
//import 'dart:io';
//
//import 'package:channel44_2/dataAPi/newsModle.dart';
//import 'package:path/path.dart';
//import 'package:path_provider/path_provider.dart';
//import 'package:sqflite/sqflite.dart';
//import 'package:sqflite/sqlite_api.dart';
//
//
// class DatabaseWorldHelper {
//
//   Database _database;
//
//   DatabaseWorldHelper._();
//
//   static const databaseName = "Channel44Database2.db";
//
//   static final DatabaseWorldHelper instance =  new DatabaseWorldHelper._();
//
//   Future<Database> get database async{
//     if(_database != null)
//       return _database;
//
//    _database =  await initDatabaseFunc();
//
//       return _database;
//
//   }
//
//   initDatabaseFunc() async {
//     Directory documentDirectory = await getApplicationDocumentsDirectory();
//     String path = join(documentDirectory.path, databaseName);
//
//     return await openDatabase(path,version:  2, onOpen: (db){}, onCreate: ( Database db, int version )async{
//             await db.execute(
//               "CREATE TABLE ENTERTAINMENT("
//               "id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,"
//               "News_Id TEXT,"
//               "title TEXT,"
//               "content TEXT,"
//               "link TEXT,"
//               "jetpack_featured_media_url TEXT"
//               "subTItle TEXT"  ")");
//     });
//   }
//
//
//   insertFirstData (NEWS api) async{
//
//     await deleteRecordall();
//
//     var db = await database;
//
//     var res = db.insert("ENTERTAINMENT",  api.toJson());
//
//     return res;
//   }
//
//  deleteRecordall()  async{
//
//      var db = await database;
//
//      var ress = db.rawDelete("DELETE FROM ENTERTAINMENT");
//
//      return ress;
//  }
//
// }
//
