import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';


class FLutterWave extends StatefulWidget{

  @override
  _FLutterWaveState createState() => _FLutterWaveState();
}

class _FLutterWaveState extends State<FLutterWave> {
  int position = 1;
  var key = UniqueKey();

// final _webview = InteractiveWebView();

WebViewController _controller = WebViewController();
var loadingPercentage = 0;


@override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    //flutterWebviewPlugin.dispose();
  }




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
      ..loadRequest(Uri.https('kayanja1.org', '/donation/flutterwave/'));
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






}