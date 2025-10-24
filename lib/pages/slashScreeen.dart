
import 'package:channel44/pages/RoutePages.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:channel44/pages/homePage.dart';

class SplashScreen extends StatefulWidget{
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>{

   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(const Duration(seconds: 5), () => Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (BuildContext context) => RoutePage()
      )));
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Stack(
        fit:  StackFit.expand,
        children: <Widget>[
          Container(
            decoration: const BoxDecoration(
              color: Color(0xff32032c),
            ),
            child:  Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  flex: 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      CircleAvatar(
                        radius: 50,
                        child: Image.asset("assets/images/logo.png"),
                      ),

                      const Padding(
                        padding: EdgeInsets.only(top: 20),),

                      Semantics(
                        label: 'Channel44 App, Welcome',
                        child: const Text("Channel44 App",
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,

                        ),
                        ),
                      )

                    ],
                  ),
                ),

                Expanded(
                  flex: 1,
                  child: Container(
                    child:  Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        CircularProgressIndicator(),
                        Padding(padding: EdgeInsets.only(top: 30,),),
                        Semantics(
                          label: 'Online Tv Station for Everyone',
                          child: Text("Online Tv Station \n for Everyone",
                          textAlign: TextAlign.center,
                          style:  TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w300,
                            color:Colors.deepOrange[300]
                          ),
                          ),
                        )
                      ],
                    ),
                  ),
                )

              ],
            ),
          )
        ],
      ),
    );
  }
}