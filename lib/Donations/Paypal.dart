
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'dart:async';

import 'package:youtube_player_flutter/youtube_player_flutter.dart';
//import 'package:webview_flutter/webview_flutter.dart';

class Paypal extends StatefulWidget{

  @override
  _PaypalState createState() => _PaypalState();
}

class _PaypalState extends State<Paypal> {

  int position = 1;
  WebViewController _controller = WebViewController();
  var loadingPercentage = 0;

  final key  = UniqueKey();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller
      ..setNavigationDelegate(NavigationDelegate(
          onPageStarted: (url){
            setState(() {
              loadingPercentage = 0;
            });
          },
          onProgress: (progress){
            setState(() {
              loadingPercentage = progress;
            });
          },
          onPageFinished: (url){
            setState(() {
              loadingPercentage = 100;
            });
          }
      ))
      ..loadRequest(Uri.https('kayanja1.org', '/donation/'));
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading:  InkWell(
          onTap: (){
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, color: Colors.grey,),
        ),

        elevation: 0,
      ),
     body: Stack(
        children:[
        WebViewWidget(controller: _controller),
          if(loadingPercentage < 100.0)
            LinearProgressIndicator(
              value: loadingPercentage / 100.0,
            )
    ]
      ),


    );
  }

//  @override
//  Widget build(BuildContext context){
//
//    Completer<WebViewController> _controller = Completer<WebViewController>();
//
//    return new MaterialApp(
////      theme: ThemeData( primaryColor: Colors.red),
//      home: new Scaffold(
//        //backgroundColor: Colors.transparent,
//        extendBodyBehindAppBar: true,
//        appBar:  new AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0.0,
//          leading: IconButton(
//            icon: Icon(Icons.arrow_back,  color: Colors.grey,),
//            onPressed: (){
//              Navigator.pop(context);
//            },
//          ),
//        ),
//        body: IndexedStack(
//          index: position,
//          children: <Widget>[
//            new WebView(
//              initialUrl: "https://kayanja1.org/donation/",
//              key: key,
//              onWebViewCreated: (WebViewController webcontroller){
//                _controller.complete(webcontroller);
//              },
//              onPageStarted: startloading,
//              onPageFinished: stoploading,
//            ),
//
//            Container(
//              color: Colors.white,
//              child:  new Center(
//                child:  new CircularProgressIndicator(),
//              ),
//            )
//
//          ],
//        ),
//
//
//      ) ,
//    );
//  }

  void startloading(String url) {

    setState(() {
      position = 1;
    });
  }

  void stoploading(String url) {
    setState(() {
      position = 0;
    });
  }
}