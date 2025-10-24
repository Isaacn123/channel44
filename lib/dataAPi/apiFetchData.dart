import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

Future<List<dynamic> > fetchDataapi () async{

  var dataApi = await http.get(Uri.parse("https://channel44tv.com/wp-json/wp/v2/posts?_embed"), headers: {"Accept": "application/json"});

   var  jsonApi = jsonDecode(dataApi.body);

   return jsonApi;
}

Future<List<dynamic>? > fetchDataStream () async{

  // var dataApi = await http.get("https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCgHTgUg9g6rQyHYf8brXc9Q&eventType=live&maxResults=1&order=date&type=video&key=AIzaSyDc8ojrhgt7_AStSuXzvvwxqYvgPdh2uok", headers: {"Accept": "application/json"});AIzaSyDc8ojrhgt7_AStSuXzvvwxqYvgPdh2uok
  //
  // var DataComplete = await http.get("https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCgHTgUg9g6rQyHYf8brXc9Q&completed&maxResults=1&order=date&type=video&key=AIzaSyDc8ojrhgt7_AStSuXzvvwxqYvgPdh2uok", headers: {"Accept": "application/json"});

  var dataApi = await http.get(Uri.parse("https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCh7ybbjIHhjOhK-VZ2tyvZg&eventType=live&maxResults=1&order=date&type=video&key=AIzaSyCjUD6ryCae0SttINStaaLFW5enzQAEsDg"), headers: {"Accept": "application/json"});



                                               // https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=YOUR_CHANNEL_ID&eventType=completed&maxResults=1&order=date&type=video&key=YOUR_API_KEY
  var DataComplete = await http.get(Uri.parse("https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCgw9YNTfxT1FM3lgivJaq1g&eventType=completed&maxResults=1&order=date&type=video&key=AIzaSyCjUD6ryCae0SttINStaaLFW5enzQAEsDg"), headers: {"Accept": "application/json"});
  // https://www.youtube.com/channel/UCgw9YNTfxT1FM3lgivJaq1g
  var datacompleteMap = jsonDecode(DataComplete.body);

  var  jsonApi = jsonDecode(dataApi.body);
  //print("JSON111111 :::::${jsonApi}");
  //print("JSON2222222 :::::${jsonApi['items']}");


  // Fetch data from second URL
  var rkmUrlChannel = "https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCgw9YNTfxT1FM3lgivJaq1g&eventType=live&maxResults=1&order=date&type=video&key=AIzaSyCjUD6ryCae0SttINStaaLFW5enzQAEsDg";
  var rkChannel = await http.get(Uri.parse(rkmUrlChannel), headers: {"Accept": "application/json"});
  var jsonResponseRKM = json.decode(rkChannel.body);



  if (kDebugMode) {
      print("JSONPAGE :::::${jsonApi['pageInfo']['totalResults'] }");
  }

     if(jsonApi['pageInfo']['totalResults'] == 1){

       if (kDebugMode) {
         print("data Availabale:::: ${jsonApi['items']}");
       }

       return jsonApi['items'];

     } else if(jsonResponseRKM['pageInfo']['totalResults'] == 1){

       if (kDebugMode) {
         print("data not  Availabale:::: ${datacompleteMap['items']}");
       }

       return jsonResponseRKM['items'];

     }else{
       print("No active streams found.");
       // return [{
       //   "response_status":0,
       //   "message_status": "No active streams found.",
       //   "option_data": datacompleteMap['items'],
       //
       // }];

       return datacompleteMap['items'];
     }



}



// Is LIVE
//https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCgHTgUg9g6rQyHYf8brXc9Q&eventType=live&maxResults=1&order=date&type=video&key=AIzaSyDc8ojrhgt7_AStSuXzvvwxqYvgPdh2uok

// IS COMPELETE//

//https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCgHTgUg9g6rQyHYf8brXc9Q&eventType=completed&maxResults=1&order=date&type=video&key=AIzaSyDc8ojrhgt7_AStSuXzvvwxqYvgPdh2uok


Future<List> fetchHealthPosts () async{
 var dataHealthPost = await http.get(Uri.parse("https://channel44tv.com/wp-json/wp/v2/posts?categories=66"), headers: {"accept":"application/json"});
 var healthToJson = jsonDecode(dataHealthPost.body);

 return healthToJson;
}


Future<List> fetchEntertainmentPosts () async{
  var dataHealthPost = await http.get(Uri.parse("https://channel44tv.com/wp-json/wp/v2/posts?categories=65"), headers: {"accept":"application/json"});
  var healthToJson = jsonDecode(dataHealthPost.body);

  return healthToJson;
}

Future<List> fetchIntermentPosts () async{
  var dataHealthPost = await http.get(Uri.parse("https://channel44tv.com/wp-json/wp/v2/posts?categories=41,39"), headers: {"accept":"application/json"});
  var healthToJson = jsonDecode(dataHealthPost.body);

  return healthToJson;
}

// Send Emails using Mailer:

Future<void> sendMailSmtp(msg)async{
  const turboServer = "pro.turbo-smtp.com";
  const turboUsernameEmail = "info@flitsdesigns.com";
  const turboUserPassword = "X5aawrCw";
  final smtpTurboMail = SmtpServer(
    turboServer,
    port: 587,
    username: turboUsernameEmail,
    password: turboUserPassword,
    ssl: false,
    // ssl: false, // Set SSL to false to disable SSL/TLS encryption
    // ignoreBadCertificate: true, // If necessary, ignore bad certificates
    // allowInsecure: true, // If necessary, allow insecure connections
  );

  final message = Message()
  ..from = const Address('info@flitsdesigns.com', 'Channel44 App')
  ..recipients.addAll(['support@channel44tv.com','smugabi3@gmail.com'])
  ..subject = "Feedback Message From Channel44 APP Users"
  ..text = msg;


  try{
    final response = await send(message, smtpTurboMail);
    print("Message sent: ${response.messageSendingEnd}");

  }on MailerException catch (e) {
    // MailerException will catch errors related to sending the email
    print("Failed to send email: $e");
  } catch (e) {
    // Catch any other exceptions
    print("Error on sending a mail: $e");
  }
}



//myfuncFet( BuildContext context) {
//  //var data = DatabaseHelper.instance.retrieveNewsPosts();
//  //
//  //print('ERROR FETCHING DAAAAT$data');
//  return new FutureBuilder(future: getChannelNewsFromDB(), builder: (context, snapshot) {
//    if (snapshot.hasData) {
//      //  print('FETCHING DAAAAT${snapshot.data}');
//      return ListView.builder(itemCount: snapshot.data.length,
//          itemBuilder: (BuildContext context, int index) {
//
//            channelNews date= snapshot.data[index];
//
//            print(date.id);
//
//            // print(snapshot.data[index].id);
//            return new Container(
//
//              child: Text(date.title),
//            );
//          });
//    }
//
//    return Container();
//  },
//
//
//  );
//}
//
//Future<List<channelNews>> getChannelNewsFromDB() async {
//  //var dbHelper = DatabaseHelper;
//  Future<List<channelNews>> news =  DatabaseHelper.instance.retrieveNewsPosts() ;
//  return news;
//}