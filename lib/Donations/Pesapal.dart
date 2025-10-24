import 'package:flutter/material.dart';
//import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter/webview_flutter.dart';

class Pesapal extends StatefulWidget{

  @override
  _PesapalState createState() => _PesapalState();
}

class _PesapalState extends State<Pesapal> {
  int position = 1;
  var key = UniqueKey();
 var url = 'https://kayanja1.org/donation/form-data/';
 WebViewController _controller = WebViewController();
 var loadingPercentage = 0;
  //Completer<WebViewController> _controller = Completer<WebViewController>();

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
    ..loadRequest(Uri.parse(url));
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
        children: [
          WebViewWidget(controller: _controller),
          if(loadingPercentage < 100.0)
            LinearProgressIndicator(
              value: loadingPercentage / 100.0,
            )

        ],
      ),


    );
  }

//  @override
//  Widget build(BuildContext context) {
//    // TODO: implement build
//    return MaterialApp(
//      home: new Scaffold(
//        extendBodyBehindAppBar: true,
//        appBar: AppBar(
//          backgroundColor: Colors.transparent,
//          leading: IconButton(
//            icon: Icon(Icons.arrow_back, color: Colors.grey,),
//            onPressed: (){
//              Navigator.pop(context);
//            },
//          ),
//          elevation: 0,
//        ),
//        body: IndexedStack(
//          index: position,
//          children: <Widget>[
//            Container(
//              margin:EdgeInsets.only(top: 150),
//
//              child:  Center(
//                child:  WebView(
//                  initialUrl: "https://kayanja1.org/donation/form-data/",
//                  key: key ,
//                  javascriptMode: JavascriptMode.unrestricted,
//                  onWebViewCreated: (WebViewController webViewcontroller){
//                    _controller.complete(webViewcontroller);
//                  },
//                  onPageFinished: stoploading,
//                  onPageStarted: startloading,
//                ),
//              ),
//            ),
//
//            Container(
//              color: Colors.white,
//              child: Center(
//                child:  CircularProgressIndicator(),
//              ),
//            )
//          ],
//        ),
//      ),
//    );
//  }

  void stoploading(String url) {
    setState(() {
      position = 0;
    });
  }

  void startloading(String url) {
    position = 1;
  }
}