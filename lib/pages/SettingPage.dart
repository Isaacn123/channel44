import 'package:channel44/dataAPi/apiFetchData.dart';
import 'package:channel44/utitlities/custom.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:new_gradient_app_bar/new_gradient_app_bar.dart';
import '../live_program/programs.dart';
final List<String> list = <String>['One', 'Two', 'Three', 'Four'];
class SettingPage extends StatefulWidget{

  @override
  _SettingPageState createState() => _SettingPageState();
}


class _SettingPageState extends State<SettingPage>{


   bool _value = false;


  void _onChanged(bool value){
    setState(() {
      _value = value;
    });
  }



  @override
  Widget build(BuildContext context) {
    // TODO: implement build

     return Scaffold(
       appBar: NewGradientAppBar(
         title: const Center( child: Text("Setting", textAlign: TextAlign.center, style: TextStyle(fontSize: 22),),),
         // gradient: LinearGradient(
         //     colors: [
         //       Color(0xfff4181a),
         //       Color(0xff32032c),
         //     ]
         // ),
         gradient: const LinearGradient(colors: [Color(0xfff4181a), Color(0xff32032c)]),
         // backgroundColorStart: Color(0xfff4181a),
         // backgroundColorEnd:  Color(0xff32032c),
         elevation: 0.1,
       ),

       body: Container(
     padding: const EdgeInsets.only( left: 20,right: 20 ,top: 0, bottom: 0),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
    const SizedBox(height: 40,),

      const Divider(),
    Container(
          padding: const EdgeInsets.only(top: 12, bottom: 12),
          child: Row(
            children: <Widget>[

              GestureDetector(
                onTap: (){
                  // Navigator.of(context).push(MaterialPageRoute(builder: (context) => const FeedBack()));
               showDialog(context: context, builder: (context) => const FeedbackDialog());
                },
                child: const Text(
                  "User FeedBack",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.black45,
                      fontWeight: FontWeight.w500
                  ),
                ),
              ),
            ],
          )
      ),
    const Divider(),
    const Divider(),
    Row(
    children: <Widget>[
    const Text(
    "Autoplay videos over Wi-Fi",
    style: TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: Colors.black54
    ),

    ),
    const Divider(),
    const SizedBox(width: 80,),
    Switch(value: _value,
    onChanged: (bool value){
    _onChanged(value);
    },)
    ],
    ),
      const Divider(),
   Container(
     padding: const EdgeInsets.only(top: 12, bottom: 12),
     child: Row(
       children:const  <Widget>[

         Text(
           "Privacy Policy",
           style: TextStyle(
               fontSize: 16,
               color: Colors.black45,
               fontWeight: FontWeight.w500
           ),
         ),
       ],
     )
   ),

    const Divider(),
    const SizedBox( height: 20,),
    const Text(
    "Terms Of Service",
    style: TextStyle(
    fontSize: 16,
    color: Colors.black45,
    fontWeight: FontWeight.w500
    ),
    ),

      const Divider(),
      const SizedBox(height: 60,),
      Container(
        padding: const EdgeInsets.only(top: 15, bottom: 13),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [

            Text(
              "Select Live Program",
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.black45,
                  fontWeight: FontWeight.w500
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 5.0),
              child: LiveProgram(),
            ),
          ],
        ),
      ),
    // _CustomList2("Terms Of Service"),
      const Divider(),


    ],
    ),
    )
    );

  }

   // void submitFeedback()async{
   //   BetterFeedback.of(context).show((UserFeedback feedback) async {
   //   //  do somthing with the feedback
   //   });
   // }
}

class FeedbackDialog extends StatefulWidget {
  const FeedbackDialog({Key? key}) : super(key: key);

  @override
  State<FeedbackDialog> createState() => _FeedbackDialogState();
}

class _FeedbackDialogState extends State<FeedbackDialog> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey();
  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
     content: Form(
       key: _globalKey,
       child: TextFormField(
         controller: _controller,
         keyboardType: TextInputType.multiline,
         decoration: const InputDecoration(
           hintText: "Enter you feedback here",
           filled: true,
         ),
         maxLines: 6,
         maxLength: 4026,
         textInputAction: TextInputAction.done,
         validator: (String? value){
           if (value == null || value.isEmpty){
             return 'Please enter a value';
           }
             return null;

         },

       ),
     ),
      actions: [
        TextButton(onPressed: ()=> Navigator.pop(context), child: const Text("Cancel")),
        TextButton(onPressed: () async{
          if(_globalKey.currentState!.validate()){
              String? message;
            try {
              final collection = FirebaseFirestore.instance.collection("ch44feedback");
              if (kDebugMode) {print("COllect:: $collection");}
              await collection.doc().set({
                'timestamp' : FieldValue.serverTimestamp(),
                'ch44feedback' : _controller.text,
              });
              message = "Feedback Sent successfully";

              // final response = collection.doc().collection('ch44feedback').
              // print("Response:: $response");
              final  reference = FirebaseFirestore.instance;
              // var snapshot = await reference.collection('ch44feedback').get();
              var snapshot = await reference.collection('ch44feedback').orderBy('timestamp', descending: true ).limit(1).get();
                // var nm =   snapshot.docs.map((e) => e.id);
                  var nm =  snapshot.docs.first.data()['ch44feedback'];

                  sendMailSmtp(nm);

    if (kDebugMode) {
              print("REDL::$nm");}

            }catch(e){

                message = "Error when sending feedback:";

                if (kDebugMode) {
                  print("error: $e");
                }



            }
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!)));
              Navigator.pop(context);
          }
        }, child: const Text("Send Message"))
      ],
    );
  }
}



class LiveProgram extends StatefulWidget {
  const LiveProgram({Key? key}) : super(key: key);

  @override
  State<LiveProgram> createState() => _LiveProgramState();
}

class _LiveProgramState extends State<LiveProgram> {
   var list  = CUSTOM_DATA();
   String? dropdownValue;
   int selectedIndex = 0;


   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dropdownValue = list.programList.first;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButton(

      items: list.programList.map<DropdownMenuItem<String>>((String? value){
          return DropdownMenuItem<String>(
            value: value!,
           child: Text(value),
        );
        }).toList(),

      value: dropdownValue,
      onTap: (){
    if (kDebugMode) {
      print("VAL: $dropdownValue");
    }

      },
      hint: const Text('Icon'),
      icon: const Icon(Icons.arrow_downward),
      isExpanded: true,
      elevation: 16,
      style: const TextStyle(color: Colors.deepPurple),

      underline: Container(
        height: 2,
        color: Colors.deepPurpleAccent,
      ),

      onChanged: (value) {
      setState(() {
        dropdownValue = value;
        selectedIndex = list.programList.indexOf(value!);
      });

      Navigator.pop(context);
      Navigator.of(context).push(MaterialPageRoute(builder: (context) => Programs(program: dropdownValue)));

        if (kDebugMode) {
          print("VAL De: $value   $selectedIndex");
        }
      
    },

        );
  }
}






