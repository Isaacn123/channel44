import 'package:channel44/src/Routes/HealthDetailpage.dart';
import 'package:channel44/dataAPi/databaseHelper.dart';
import 'package:channel44/dataAPi/models_db/HealthModles.dart';
import 'package:channel44/dataAPi/saveData.dart';
import 'package:connectivity/connectivity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:html/parser.dart';
import 'package:channel44/pages/newsDetailpage.dart';
class HealthNewsWidgetPage extends StatefulWidget{
  const HealthNewsWidgetPage({super.key});


  @override
  _HealthNewsWidgetPageState createState() => _HealthNewsWidgetPageState();
}

class _HealthNewsWidgetPageState extends State<HealthNewsWidgetPage> {

  late Future<List<dynamic>> myhealth ;

     @override
  void initState() {
    // TODO: implement initState
       myhealth = getFetchedData();
    super.initState();
    _LoaddataFromApi();
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Center(
      child: FutureBuilder(
        future:  myhealth,
        builder: (context, snapshot){
          if(snapshot.hasData){


           return ListView.builder(
             itemCount: snapshot.data!.length,
             itemBuilder: (BuildContext context, int index){
               HealthModels  healthPost = snapshot.data![index];
               if (kDebugMode) {
                 print('MY HELTH ID::: ${healthPost.id}');
               }

               var string = _parseHtlstring(
                 healthPost.subTitle
               );
               return  GestureDetector(
                 onTap: (){
                   Navigator.push(context, MaterialPageRoute(
                     builder: (context)=> HealthDetailPage(NewsDataAPI: snapshot.data![index])
                   ));
                 },
                 child: Card(
                    child: ListTile(
                    leading: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 84,
                        maxHeight: 84,
                        minHeight: 44,
                        minWidth: 44
                      ),
                      child: FadeInImage.assetNetwork(

                          placeholder: "assets/images/thumbnailPlaceholder.jpeg",
                          image: healthPost.featuredMediaUrl,

//                            healthPost['jetpack_featured_media_url']
                      ),
                    ),
                    title: const AutoSizeText(
                      ''
                     // healthPost['title']['rendered']
                      , maxLines: 2,  presetFontSizes:  [16, 15, 14],),
                    subtitle:
                     AutoSizeText(string, maxLines: 2, style: TextStyle()),





                    trailing: const Icon(Icons.more_vert),
                    isThreeLine: true,
                    ),
              ),
               );
             },
           );
          }
          return const CircularProgressIndicator();
        },
      ),
    );
  }

  _LoaddataFromApi() async {




    final  connectivityResult =  await (Connectivity().checkConnectivity());

    if(connectivityResult == ConnectivityResult.mobile){

      if (kDebugMode) {
        print("CONECTED NOW TO CHANNEL44  MOBILE");
      }

      var respo = saveHealthData();

      await respo.fetchHealthPosts();
      Future.delayed(const Duration(seconds: 1));

    }else if( connectivityResult == ConnectivityResult.wifi){


      if (kDebugMode) {
        print("CONECTED NOW TO CHANNEL44  WIFI");
      }
      var respo = saveHealthData();

      await respo.fetchHealthPosts();
      Future.delayed(const Duration(seconds: 1));

    } else{
      myhealth = DatabaseHelper.instance.retrieveDataFromHealthTbl();
      if (kDebugMode) {
        print("NO CONNECTION ESTABLISHED" );
      }
    }


  }
}

String _parseHtlstring(String htmlString){

  var document = parse(htmlString);
  String parsedString = parse(document.body!.text).documentElement!.text;
  return parsedString;
}

  Future<List<HealthModels>> getFetchedData () async{

  Future<List<HealthModels>> datares = DatabaseHelper.instance.retrieveDataFromHealthTbl();

  return datares;
}


