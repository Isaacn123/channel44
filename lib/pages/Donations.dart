import 'dart:async';
import 'package:channel44/pages/RoutePages.dart';
// import 'package:custom_radio_button/custom_radio_button.dart';
// import 'package:custom_radio_button/radio_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:channel44/my_flutter_app_icons.dart';
import 'package:url_launcher/url_launcher.dart';
//import 'package:url_launcher/url_launcher.dart';


class Donations extends StatefulWidget {

  @override
  _DonationsState createState() => _DonationsState();
}

class _DonationsState extends State<Donations> {
  late String _selectedValue;

  Color _color= Colors.white;
  Color _color1= Colors.white;
  Color _color2= Colors.white;


  late Future<void> _luncher;
  String phonenumber = " ";
  String _launchUrlPaypal = "https://kayanja1.org/donation/";
  String _launchUrlPesapal = "https://kayanja1.org/donation/form-data/";
  String _launchUrlFLutterWave = "https://kayanja1.org/donation/flutterwave/";


//
  Future<void> _futureinBroswer ( String url) async{

    if ( await canLaunch(url)){

      await launch(url, forceSafariVC: false, forceWebView: false, headers: <String, String> {'header':'header_value'});

    }else{

      throw 'Could not Launch The ::: $url';
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    //getValue(_selectedValue);

   // print("MYVALUE -:" + _selectedValue);

  }

  @override
  Widget build(BuildContext context) {

    MediaQueryData queryData;
    queryData = MediaQuery.of(context);

    // TODO: implement build
   // _EwaletSection();
    return Container(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: CustomScrollView(
            slivers: <Widget>[
              SliverAppBar(
                leading: IconButton(
                    icon: new Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (_) => RoutePage()
                      ));
      }
                    ),
                backgroundColor: Colors.transparent,
                primary: true,
                expandedHeight: 200,
                pinned: false,
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.asset("assets/images/bannerHeader.jpg"
                    , fit: BoxFit.cover,
                  ),

                  //title: new Text("Donations"),
                ),
              ),

              SliverList(
                delegate: SliverChildListDelegate(
                    List<Widget>.generate(1, (i) {
                      if (kDebugMode) {
                        print("INDEX :: $i" );
                      }
                      return Column(
                        children: <Widget>[
                          _PaypalSection(context),
                          _PesaPalSection(context),
                          _FlutterwaveSection(context, i)
                         
                        ],
                      );
                    })
                ),


              )


            ],
          ),
        ),
      ),
    );
  }


  Widget _PaypalSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 100),
      child: _ButtonContainer(context));

  }

  Widget _PesaPalSection(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(top: 10),
        child: _PepsapalContainer(context));

  }

  Widget _FlutterwaveSection(BuildContext context, int index) {
    return Container(
        margin: EdgeInsets.only(top: 10),
        child: _FLutterWaveContainer(context,index ));

  }

  // Widget _PaypalSection2() {
  //   List<RadioModel> _myDonationListBtns = <RadioModel>[];
  //
  //   _myDonationListBtns.add(RadioModel(
  //       false,
  //       Icon(Icons.whatshot, color: Colors.white,),
  //       "Paypal",
  //       Colors.blue));
  //
  //   return CustomRadioGroupWidget(
  //     radioList: _myDonationListBtns,
  //     onChanged: getValue,
  //     isSquareRadioGroup: false,
  //   );
  // }

  // Widget _PayPalSection(BuildContext context) {
    // List<RadioModel> myDonationListBtns = <RadioModel>[];
    //
    //
    // myDonationListBtns.add(RadioModel(
    //     true,
    //     const Icon(MyFlutterApp.cc_paypal, color: Colors.blueAccent,),
    //     "Paypal",
    //     Colors.redAccent));
    //
    // myDonationListBtns.add(RadioModel(
    //     false,
    //     const Icon(Icons.payment, color: Colors.deepOrange,),
    //     "PaysaPal",
    //     Colors.black54));
    //
    // myDonationListBtns.add(RadioModel(
    //     false,
    //     const Icon(Icons.payment, color: Colors.yellow,),
    //     "Flutterwave",
    //     Colors.black54));
    //
    // return  CustomRadioGroupWidget(
    //     radioList: myDonationListBtns,
    //     onChanged: getValue,
    //     isSquareRadioGroup: false,
    //   );

  // }

  void getValue(String value) {
    BuildContext context;
    _selectedValue = value;

if(_selectedValue == "Paypal"){
//  Navigator.push(context, MaterialPageRoute(
//   builder: (_) => Paypal()
//  ));
  if (kDebugMode) {
    print("VAAA" + _selectedValue);
  }
}

     //generateRoute;

  }


  Widget _ButtonContainer (BuildContext context){

    return Container(

      margin: new EdgeInsets.only(left: 25.0, right: 25.0, top: 8.0, bottom: 8.0),
      width: double.maxFinite,
      height: 80,
       child: InkWell(
         onTap: (){
       print("AM TAPPED ON ");
       _futureinBroswer(_launchUrlPaypal);
//       Navigator.push(context, MaterialPageRoute(
//         builder:  (_) => Paypal()
//       ));
         setState(() {
           _color2 = Colors.black54;
         });
         },
           child: new Center(
       child: new Row(
       mainAxisAlignment: MainAxisAlignment.center,
         children: <Widget>[
           IconButton(
             icon: Icon(MyFlutterApp.cc_paypal, color: Colors.blue,),
             onPressed: null,
           ),
           new Text("Paypal", style:  TextStyle( fontSize: 18.0, fontWeight: FontWeight.bold),)

         ],
       ),
    ),
       ),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 10,
            spreadRadius: 3,
            offset: Offset(
              5,5
            )
          )
        ],
        color: _color2,
        border: new Border.all(width: 1, color: _color2),
        borderRadius: const BorderRadius.all(const Radius.elliptical(100, 100))
      ) ,
    );
  }
  Widget _PepsapalContainer (BuildContext context){

    return Container(

      margin: new EdgeInsets.only(left: 25.0, right: 25.0, top: 8.0, bottom: 8.0),
      width: double.maxFinite,
      height: 80,
      child: InkWell(
        onTap: (){
          _futureinBroswer(_launchUrlPesapal);
//         Navigator.push(context, MaterialPageRoute(
//           builder: (_) => Pesapal()
//         ));
        setState(() {
          _color1 = Colors.redAccent;
        });

        },
        child: new Center(
          child: new Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset("assets/fonts/visa_master.png", scale: 10,),
              IconButton(
                icon: Icon(Icons.payment, color: Colors.deepOrange, size: 30,),
                onPressed: null,
              ),
              new Text("Pesapal", style:  TextStyle( fontSize: 18.0, fontWeight: FontWeight.bold),)

            ],
          ),
        ),
      ),
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: Colors.grey,
                blurRadius: 10,
                spreadRadius: 3,
                offset: Offset(
                    5,5
                )
            )
          ],
          color: _color1,
          border: new Border.all(width: 1, color: _color1),
          borderRadius: const BorderRadius.all(const Radius.elliptical(100, 100))
      ) ,
    );
  }
  Widget _FLutterWaveContainer (BuildContext context, int index){
    return Container(

      margin: new EdgeInsets.only(left: 25.0, right: 25.0, top: 8.0, bottom: 8.0),
      width: double.maxFinite,
      height: 80,
      child: InkWell(
        onTap: (){
      if (kDebugMode) {
        print("AM TAPPED ON FLutter Wave $index");
      }
          _futureinBroswer(_launchUrlFLutterWave);
          Timer( const Duration(seconds: 3), () {
            closeWebView();
          });
//         Navigator.push(context, MaterialPageRoute(
//           builder: (context) => FLutterWave()
//         ));
        setState(() {
          _color = Colors.amber;
        });
        },
        child: new Center(
          child: new Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset("assets/fonts/visa_master.png", scale: 10,),
              IconButton(
                icon: Icon(Icons.payment, color: Colors.yellow, size: 30,),
                onPressed: null,
              ),
              new Text("FlutterWave", style:  TextStyle( fontSize: 18.0, fontWeight: FontWeight.bold),)

            ],
          ),
        ),
      ),
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: Colors.grey,
                blurRadius: 10,
                spreadRadius: 3,
                offset: Offset(
                    5,5
                )
            )
          ],
          color: _color,
          border: new Border.all(width: 1, color: _color),
          borderRadius: const BorderRadius.all(const Radius.elliptical(100, 100))
      ) ,
    );
  }



}
