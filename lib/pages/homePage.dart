import 'package:channel44/pages/Donations.dart';
import 'package:channel44/pages/RoutePages.dart';
import 'package:channel44/pages/watchLiveVideo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
// import 'package:gradient_app_bar/gradient_app_bar.dart';
import 'package:channel44/Widgets/appBarCustomTabs.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:new_gradient_app_bar/new_gradient_app_bar.dart';

class HomePage extends StatefulWidget{
  @override
  _homePage createState() => _homePage();
}


class _homePage extends State<HomePage>{

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(


      appBar: NewGradientAppBar(
        title: Row(

          children: <Widget>[
            Container( padding: const EdgeInsets.only(left: 40,bottom: 8), child: const Text("Channel", textAlign: TextAlign.center, style: TextStyle(fontSize: 22),),),
            Container( padding: const EdgeInsets.only(left: 5, bottom: 10),child: Image.asset("assets/images/logo.png", height: 42,),)
          ]
        ),
        gradient: const LinearGradient(colors: [Color(0xfff4181a),  Color(0xff32032c)]),
        // backgroundColorStart: Color(0xfff4181a),
        // backgroundColorEnd:  Color(0xff32032c),
        elevation: 0.1,
      ),

      drawer: Drawer(
        child: Container(
          color: Color(0xff32032c),
          child: ListView(
          children: <Widget>[
            UserAccountsDrawerHeader(
              accountName: const Text("Robert Kayanja Ministries",),
              accountEmail: const Text("info@robertkayanjaministries.org"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: const Color(0xfff4181a),
                child: Image.asset("assets/images/rk_tv.jpg"),
              ),
              decoration: const BoxDecoration(
              ),

            ),
            ListTile(
              onTap: (){
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => RoutePage()
                  )
                );
//                Navigator.of(context, MaterialPageRoute(
//                    builder: (context)=> RoutePage()
//                ));
              },

              title: const Text("Home Page",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w400
              ),
              ),
              trailing:  Icon(Icons.arrow_upward, color: Colors.white,),
            ),
            const ListTile(

              title: Text("Events Page",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w400
                ),
              ),
              trailing:  Icon(Icons.assignment_turned_in_outlined, color: Colors.white,),
            ),
//            ListTile(
//              onTap: (){
//                Navigator.of(context).pop();
//                Navigator.of(context).push(MaterialPageRoute(
//                    builder: (context)=> YoutubeLive()
//                ));
//              },
//              title: Text("Watch Live",
//                style: TextStyle(
//                    color: Colors.white,
//                    fontSize: 18,
//                    fontWeight: FontWeight.w400
//                ),
//              ),
//              trailing:  Icon(Icons.live_tv, color: Colors.white,),
//            ),

            ListTile(
              onTap: (){

                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => Donations()
                ));
              },

              title: const Text("Donate",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w400
                ),
              ),
              trailing:  Icon(Icons.favorite, color: Colors.white,),
            ),


            Divider(
              color: Colors.grey[600],
            ),
            Divider(
              color: Colors.grey[600],
            ),
            ListTile(

              onTap: (){
                Navigator.of(context).pop();
                Signout();
              },

              title: const Text("SignOut",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w400
                ),
              ),
              trailing:  const Icon(Icons.close, color: Colors.white,),
            ),
            ListTile(

              onTap: (){
                Navigator.of(context).pop();
              },

              title: const Text("Close",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w400
                ),
              ),
              trailing:  Icon(Icons.close, color: Colors.white,),
            ),
          ],
          ),
        ),
      ),

      body: CustomebodyContent(),



    );
  }
}

Signout()async{
     try {
       FirebaseAuth.instance.signOut();
       await GoogleSignIn().signOut();
       return true;
     }on Exception catch (_) {
       return false;
     }
}



