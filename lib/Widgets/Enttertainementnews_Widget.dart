import 'package:channel44/src/Routes/EntertainmentDetailpage.dart';
import 'package:channel44/dataAPi/databaseHelper.dart';
import 'package:channel44/dataAPi/models_db/EntertainmentModel.dart';
import 'package:channel44/dataAPi/saveData.dart';
import 'package:connectivity/connectivity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class EntertainmentWidgetPage extends StatefulWidget{

  @override
  _EntertainmentWidgetPageState createState() => _EntertainmentWidgetPageState();
}

class _EntertainmentWidgetPageState extends State<EntertainmentWidgetPage> {

  late Future<List<dynamic>> _futureEntertain;

  @override
  void initState() {
    // TODO: implement initState
    _futureEntertain = getallEntertainment();
    super.initState();

    _fetchFromAPIData();
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
      return FutureBuilder(
          future: _futureEntertain,

          builder: (context, snapshot){
            if(snapshot.hasData){

              return GridView.count(
                  crossAxisCount: 2,
                  children: List.generate(snapshot.data!.length, (i) {

                     EntertainmentModel feedEntertain = snapshot.data![i];
                     if (kDebugMode) {
                       print(feedEntertain.date);
                     }

//                    var year = DateTime.parse(feedEntertain.date).year.toString();
//                    var day = DateTime.parse(feedEntertain.date).day.toString();
//                    var month = DateTime.parse(feedEntertain.date).month.toString();
//                    var hour  = DateTime.parse(feedEntertain.date).hour.toString();
//                    var min = DateTime.parse(feedEntertain.date).minute.toString();
//                    var sec = DateTime.parse(feedEntertain.date).second.toString();
                   // var myDate = day+" -"+ month + " -"+ year+  ", " + hour+" :"+ min + " : "+ sec;

                    return GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(
                            builder: (context) => EntertainmentDetailPage(NewsDataAPI: snapshot.data![i])
                        ));
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Expanded(
                              child: Card(
                                  clipBehavior: Clip.antiAlias,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network(
                                        snapshot.data![i].featuredMediaUrl
                                        , fit: BoxFit.cover
                                    ),

                                  )
                              )

                          ),
                          Container(
                            padding: const EdgeInsets.all(5),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: <Widget>[
                                Text(snapshot.data![i].title, style:  const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),),
                                // Text(myDate)
                              ],
                            ),
                          )
                        ],
                      ),
                    );
                  }));

            }
            return const Center(
              child: CircularProgressIndicator(),
            );
          });
  }

  _fetchFromAPIData () async{

    final  _connectivityResult =  await (Connectivity().checkConnectivity());

    if(_connectivityResult == ConnectivityResult.mobile){
      if (kDebugMode) {
        print("CONECTED NOW TO CHANNEL44  MOBILE");
      }

      var entertaniment = saveEntertainmentData();

      await entertaniment.SaveAllEntertaniment();
      Future.delayed(const Duration( seconds: 1));

    }else if( _connectivityResult == ConnectivityResult.wifi){


      print("CONECTED NOW TO CHANNEL44  WIFI");
      var entertaniment = saveEntertainmentData();

      await entertaniment.SaveAllEntertaniment();
      Future.delayed(const Duration( seconds: 1));

    } else{
      _futureEntertain = DatabaseHelper.instance.fetchEntertainmentData();
      print("NO CONNECTION ESTABLISHED" );
    }



  }
}

 Future<List<EntertainmentModel>> getallEntertainment() async{

  Future<List<EntertainmentModel>>  entainment = DatabaseHelper.instance.fetchEntertainmentData();

  return entainment;
}

