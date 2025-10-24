import 'dart:io';
import 'package:channel44/dataAPi/models_db/EntertainmentModel.dart';
import 'package:channel44/dataAPi/models_db/HealthModles.dart';
import 'package:channel44/dataAPi/models_db/LOCALModles.dart';
import 'package:channel44/dataAPi/models_db/WorldnewsModel.dart';
import 'package:channel44/dataAPi/newsModle.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';
import 'package:path/path.dart';

import 'databaseModel.dart';


class DatabaseHelper{

  DatabaseHelper._();

  static const databaseName = 'Channel44Database.db';
  late final Database _database;

  static final DatabaseHelper instance = DatabaseHelper._();



  Future<Database> get database async{
    if(_database != null)
      return _database;

    _database = await initializeDatabase();

     return _database;

  }

  initializeDatabase()  async{
    Directory documentDirectory = await getApplicationDocumentsDirectory();

    String path = join(documentDirectory.path, databaseName);

    return await openDatabase(path, version: 1, onOpen: (db){},
        onCreate: (Database db, int version) async{

        await     db.execute(
            "CREATE TABLE NEWSAPIDATA("
                "id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,"
                "News_Id  INTEGER,"
                "title TEXT,"
                "content TEXT,"
                "date TEXT,"
                "jetpack_featured_media_url TEXT,"
                "link TEXT"
                ")");

        await  db.execute(
          "CREATE TABLE WORLDNEWS ("
              "id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,"
              "worldNewsId INTEGER,"
              "title TEXT,"
              "subTitle TEXT,"
              "content TEXT,"
              "date TEXT,"
              "featuredMediaUrl TEXT,"
              "link TEXT"
              ")");

        await db.execute(
            "CREATE TABLE ENTERTAINMENTS("
                "id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,"
                "entertainmentNewsId INTEGER,"
                "title TEXT,"
                "subTitle TEXT,"
                "content TEXT,"
                "link TEXT,"
                "date TEXT,"
                "featuredMediaUrl TEXT"
                ")");

        await db.execute(
            "CREATE TABLE HEALTHDATATABLE("
                "id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,"
                "healthNewsId  INTEGER,"
                "title TEXT,"
                "subTitle TEXT,"
                "content TEXT,"
                "date TEXT,"
                "featuredMediaUrl TEXT,"
                "link TEXT" ")"
        );


        await db.execute(
            "CREATE TABLE LOCALNEWSTABLE("
                "id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,"
                "LocalNewsId  INTEGER,"
                "title TEXT,"
                "subTitle TEXT,"
                "content TEXT,"
                "date TEXT,"
                "featuredMediaUrl TEXT,"
                "link TEXT" ")"
        );






        });


  }


//
//  Void _createTableV2 (Database db){
//
//    db.execute("DROP TABLE IF EXISTS WORLDNEWS");
//    db.execute(
//        "CREATE TABLE NEWSAPIDATA("
//            "id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,"
//            "News_Id  INTEGER,"
//            "title TEXT,"
//            "content TEXT,"
//            "date TEXT,"
//            "jetpack_featured_media_url TEXT,"
//            "link TEXT"
//            ")");
//
//  }






  CreateNEwsAPIDATA (NEWS newsApi) async{
     await EmptyListDataApi();
     final db = await database;

     final responce = await db.insert("NEWSAPIDATA", newsApi.toJson());

     return responce;
  }
  
  
  CreateWorldNewsApi(WorldModel world) async{

    await deleteAllchannelWorld();

    var db = await database;
    
    var respo = await db.insert("WORLDNEWS", world.toJson());

    return respo;
  }


  EmptyListDataApi () async{
    final db =  await database;

    final res = await db.rawDelete("DELETE FROM NEWSAPIDATA");

    return res;
  }
  
  checkData () async{
    var db = await database;
    
    var result = db.rawQuery('SELECT * FROM tagTable WHERE id="1"');

     return result;
  }

  Future<int> deleteAllchannelWorld() async{
    final db = await database;
    final res = await db.rawDelete("DELETE FROM WORLDNEWS");

    return res;
  }


  insertFirstData (NEWS api) async{

    await deleteRecordall();

    var db = await database;

    var res = db.insert("ENTERTAINMENT",  api.toJson());

    return res;
  }

  deleteRecordall()  async{

    var db = await database;

    var ress = db.rawDelete("DELETE FROM ENTERTAINMENT");

    return ress;
  }



  ///////////CREATING INSERT FOR HEALTH TABLE////////

  insertintoHealthtable(HealthModels healthModels) async{
    await deleteAllHealth();
    Database db = await database;

    var result = await db.insert("HEALTHDATATABLE", healthModels.toMap());

    return result;
  }


  deleteAllHealth() async{
    Database db = await database;
    var res = db.rawDelete("DELETE FROM HEALTHDATATABLE");
    return res;
  }

 Future<List<HealthModels>> retrieveDataFromHealthTbl() async{

   final Database db = await database;

   final List<Map<String, dynamic>> mydatalist = await db.query("HEALTHDATATABLE") ;


   return List.generate(mydatalist.length, (i){

      return HealthModels(
          id: mydatalist[i]['id'],
          healthNewsId: mydatalist[i]['healthNewsId'],
          subTitle: mydatalist[i]['subTitle'],
          title: mydatalist[i]['title'],
          content: mydatalist[i]['content'],
          date:  mydatalist[i]['date'],
          featuredMediaUrl: mydatalist[i]['featuredMediaUrl'],
          link: mydatalist[i]['link']
      );
    });
 }

////////////////////END HEALTH TABLE/////////////////


////////////////////INSERT FOR ENTERTAINMENT ////////////////////

   insertInToEntertainmentTable (EntertainmentModel entertainmentModel) async{
     await deleteAllEntertainmentTable();
    final Database db = await database;

     var result = await db.insert("ENTERTAINMENTS", entertainmentModel.toMap());

     return result;

   }


  deleteAllEntertainmentTable () async{
    final Database db = await database;

       var delete = db.rawDelete("DELETE FROM  ENTERTAINMENTS");

       return delete;
  }


  Future<List<EntertainmentModel>> fetchEntertainmentData () async{

    final Database db = await database;

    List<Map<String, dynamic>> mydataMaps = await db.query("ENTERTAINMENTS");

    return List.generate(mydataMaps.length, (i){

      return EntertainmentModel(
          id: mydataMaps[i]['id'],
          entertainmentNewsId: mydataMaps[i]['healthNewsId'],
          subTitle: mydataMaps[i]['subTitle'],
          title: mydataMaps[i]['title'],
          content: mydataMaps[i]['content'],
          date:  mydataMaps[i]['date'],
          featuredMediaUrl: mydataMaps[i]['featuredMediaUrl'],
          link: mydataMaps[i]['link']
      );

    });
  }




////////////////////END TABLE HERE ///////////////////////




  ////////////////////INSERT FOR ENTERTAINMENT ////////////////////

  insertInToLOcalNewsTable (LocalModles localModles) async{
    await deleteAllLOcalNewsTable();
    final Database db = await database;

    var result = await db.insert("LOCALNEWSTABLE", localModles.toMap());

    return result;

  }


  deleteAllLOcalNewsTable () async{
    final Database db = await database;

    var delete = db.rawDelete("DELETE FROM  LOCALNEWSTABLE");

    return delete;
  }


  Future<List<LocalModles>> fetchLOCALNEWSData () async{

    final Database db = await database;

    List<Map<String, dynamic>> mydataMaps = await db.query("LOCALNEWSTABLE");

    return List.generate(mydataMaps.length, (i){

      return LocalModles(
          id: mydataMaps[i]['id'],
          LocalNewsId: mydataMaps[i]['LocalNewsId'],
          subTitle: mydataMaps[i]['subTitle'],
          title: mydataMaps[i]['title'],
          content: mydataMaps[i]['content'],
          date:  mydataMaps[i]['date'],
          featuredMediaUrl: mydataMaps[i]['featuredMediaUrl'],
          link: mydataMaps[i]['link']
      );

    });
  }




////////////////////END TABLE HERE ///////////////////////


  getNews(int id) async{
    final db = await database;
    var res = await db.query("newsPosts", where: "id= ?", whereArgs: [id]);
    return res.isNotEmpty ? channelNews.fromMap(res.first) : null;
  }

  Future<List<channelNews>> getAllchannelnews() async {
    final db = await database;
    var res = await db.query("NEWSAPIDATA");
    List<channelNews> list =
    res.isNotEmpty ? res.map((c) => channelNews.fromMap(c)).toList() : [];
    return list;
  }

  Future<List<Map<String, dynamic>>?>  dataNewsss() async{
    final Database db = await database;
    Map<String, dynamic> value;

    List<Map<String,dynamic>> rec = await db.rawQuery("SELECT * FROM NEWSAPIDATA");

       value = rec[rec.length -1];
  }


  Future<List<channelNews>> retrieveNewsPosts () async{
    final Database db = await database;

    final List<Map<String, dynamic>> maps = await db.query('NEWSAPIDATA');

    return List.generate(maps.length, (i){
      // print(maps[i]);
      return channelNews(
          id: maps[i]['id'],
          News_Id: maps[i]['id'],
          title: maps[i]['title'],
          content: maps[i]['content'],
          date:  maps[i]['date'],
          jetpack_featured_media_url: maps[i]['jetpack_featured_media_url'],
          link: maps[i]['link']

      ) ;
    });


  }


  Future<List<NEWS>> getAllMovies_world() async {
    final db = await database;
    var res = await db.query("NEWSAPIDATA");
    List<NEWS>  list =
    res.isNotEmpty ? res.map((m) => NEWS.fromJson(m)).toList() : [];
    return list;
  }

  Future<List<WorldModel>>  getWorldNews() async{

    final Database db = await database;

    final List<Map<String, dynamic>> maps = await db.query('WORLDNEWS');

   return List.generate(maps.length, (i){
//      print(maps[i]);
        // print(maps[i]['title']);
      return WorldModel(
        id: maps[i]['id'],
        worldNewsId: maps[i]['worldNewsId'],
        title: maps[i]['title'],
        content: maps[i]['content'],
        date: maps[i]['date'],
        subTitle: maps[i]['subTitle'],
        featuredMediaUrl: maps[i]['featuredMediaUrl'],
        link: maps[i]['link']
      );
    });
  }



}