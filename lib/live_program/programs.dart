
import 'package:badges/badges.dart' as badges;
import 'package:channel44/pages/homePage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:new_gradient_app_bar/new_gradient_app_bar.dart';

import '../models/liveprogram.dart';
import '../models/program_comments.dart';
import '../pages/RoutePages.dart';
import 'onboding/onboding_screen.dart';
// import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
DateFormat formatter = DateFormat('d EEE MMM yyyy');
class Programs extends StatefulWidget {
  final String? program;
  const Programs({Key? key, this.program}) : super(key: key);

  @override
  State<Programs> createState() => _ProgramsState();
}

class _ProgramsState extends State<Programs> {
  // late Future<List<QueryDocumentSnapshot<Object?>>> liveprogram;


@override
  void initState() {
    // TODO: implement initState
    super.initState();
    // liveprogram = getProgramPosts("${widget.program}");
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffe1d0d4),
      appBar: NewGradientAppBar(
        gradient: const LinearGradient(colors: [Color(0xfff4181a),  Color(0xff32032c)]),
        leading: GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => RoutePage()));
          },
          child: Icon(Icons.arrow_back, size: 30,),
        ),
      ),
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot){

          if(snapshot.connectionState == ConnectionState.active)
            {
              if(snapshot.data == null)
                {
                     Future.delayed(const Duration(seconds: 2),(){
                       Future.microtask(() => showDialog(context: context, builder: (_) => LoginOPtions()));
                     });
                  // WidgetsBinding.instance.addPersistentFrameCallback((_) => showDialog(context: context, builder: (_) => const LoginOPtions()));
                } else{
            if (kDebugMode) {
              print("USER DATA : ${snapshot.data}");
            }
              }
            }

       return StreamBuilder<List<Program>>(
         stream: fetchProgramPosts(widget.program!.trim(), context),
         builder: (
             BuildContext context,
             AsyncSnapshot<dynamic> snapshot) {
    if (kDebugMode) {
      print("FIRST S: ${snapshot.data}");
    }

           if(snapshot.connectionState == ConnectionState.waiting)
             {

               return const Center(child: CircularProgressIndicator());

             } else if(snapshot.hasError)
               {
                 return Center(child: Text("Error: ${snapshot.error}"));
               }
              else if(snapshot.data == null || snapshot.data!.isEmpty)
                {if (kDebugMode) {
                  print("SnapDATA : ${snapshot.data}");
                }
                  return const Center(child: Text('No data found.'));
                } else{
    if (kDebugMode) {
      print("SnapDATA : ${snapshot.data!.length}");
    }
             // return const Center(child: Text("Data Available!"),);
             return ListView.builder(
                 itemCount: snapshot.data!.length,
                 itemBuilder: (context, index) {
    if (kDebugMode) {
      print("KL:${snapshot.data[index].message}");
    }
                   return SingleCardProgram(programdata:snapshot.data[index],program: widget.program!,);
                 });
           }

         },); //const Center(child: CircularProgressIndicator(),);
        },),

      floatingActionButton: FloatingActionButton(
        onPressed: () {

         FirebaseAuth.instance.currentUser != null ?  showDialog(context: context, builder: (s) => FeedbackDialog(program:widget.program)):
         showDialog(context: context, builder: (_){
           return AlertDialog(
             actions: [
               TextButton(onPressed: (){
                 Navigator.of(context).pop();
               }, child: const Text("Ok", style: TextStyle(fontSize: 15),))
             ],
             icon: const Icon(Icons.notification_important, size: 20,),
             title: const Text("Access Denied", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20, color: Colors.black), textAlign: TextAlign.center,),
             content: const Text("Please sign in to proceed with posting your message", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w300, color: Colors.black54, fontStyle: FontStyle.italic),),
           );
         });
        },
        child: const Text("Post"),
      ),
    );
  }
}



class SingleCardProgram extends StatelessWidget {
  final Program?  programdata;
  final String? program;
  const SingleCardProgram({Key? key, this.programdata, this.program}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    DateFormat formatter = DateFormat('d EEE MMM yyyy');
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
        shadowColor: Colors.black,
        color: const Color(0xfff4eeed),
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 16.0),
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children:[
                      Text(programdata!.category, style: const TextStyle(fontSize: 23, fontStyle: FontStyle.normal),),
                      Row(
                        // mainAxisSize: MainAxisSize.min, // Set mainAxisSize to min
                        children:[
                          SizedBox(
                            width: 200,
                            child: ListTile(
                              leading: const Icon(Icons.timer, size: 18,),
                              title: Text(formatter.format(programdata!.created), style: const TextStyle(fontSize: 13, color: Colors.grey),),
                            ),
                          ), // Add some spacing between the ListTile and Container
                          const SizedBox(
                            height: 10,
                            child: Text("Posted", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w400),),
                          ),
                        ],
                      ),

                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    programdata!.message,
                    style: TextStyle(color: Colors.black.withOpacity(0.6), fontSize: 15),textAlign: TextAlign.left,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      backgroundImage: NetworkImage(programdata!.photoURL),
                      // child: Text("N"),
                    ),
                    title: Text(programdata!.author, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),),
                    subtitle: Row(
                      children: const [
                        Icon(Icons.message, size: 15,),
                        SizedBox(width: 5,),
                        Text("6", style: TextStyle(fontSize: 13, color: Colors.amber, fontWeight: FontWeight.w600),),
                        SizedBox(width: 40,),
                        Text("responded")
                      ],
                    ),
                  ),
                ),

                TextButton(
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all<Color>(Colors.redAccent.shade200.withOpacity(0.8)),
                    ),
                    onPressed: (){

    FirebaseAuth.instance.currentUser != null ?  Navigator.of(context).push(MaterialPageRoute(builder: (context) => SignleCardDetail(detail:programdata, program: program!,))):
    showDialog(context: context, builder: (_){
      return AlertDialog(
        actions: [
          TextButton(onPressed: (){
            Navigator.of(context).pop();
          }, child: const Text("Ok",style: TextStyle(fontSize: 15),))
        ],
      icon: const Icon(Icons.notification_important, size: 20,),
      title: const Text("Access Denied", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20, color: Colors.black), textAlign: TextAlign.center,),
      content: const Text("Please sign in to proceed with posting your message", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w300, color: Colors.black54, fontStyle: FontStyle.italic),)

      );

    });

                      // Navigator.of(context).push(MaterialPageRoute(builder: (context) => SignleCardDetail(detail:programdata, program: program!,)));
                    },
                    child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: const Text("REPLAY TO  POST", style: TextStyle(color: Colors.yellow),textAlign: TextAlign.center,),
                ))

              ],
            ),
          ),
        ),
      )
    );
  }
}

class SignleCardDetail extends StatefulWidget {
  final Program? detail;
  final String? program;
  const SignleCardDetail({Key? key,  this.detail, this.program}) : super(key: key);

  @override
  State<SignleCardDetail> createState() => _SignleCardDetailState();
}

class _SignleCardDetailState extends State<SignleCardDetail> {
  final TextEditingController _controller = TextEditingController();
  final _focusNode = FocusNode();

  String? postId;
  DateFormat formatter = DateFormat('d EEE MMM yyyy');
  void getid()async{
    var userpost = await FirebaseFirestore.instance.collection("Channel44LivePrograms")
        .doc(widget.detail!.category)
        .collection(widget.detail!.category)
        .where('created', isEqualTo: widget.detail!.created).get();
    // print(userpost.docs.first.id);
    var docId = userpost.docs.first.id;

    setState(() {
      postId = userpost.docs.first.id;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getid();
  }

  @override
  Widget build(BuildContext context) {

      return Scaffold(
        backgroundColor: const Color(0xffe1d0d4),
        resizeToAvoidBottomInset: true,

        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(
                Icons.arrow_back, size: 25, color: Colors.blueGrey,)),


        ),
        body: SafeArea(
          child: Column(
            children: [
              ListTile(

                leading: CircleAvatar(
                  // backgroundColor: Colors.yellow,
                  backgroundImage: NetworkImage(widget.detail!.photoURL),
                  radius: 30,
                  // child: Text("N"),
                ),
                title: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    children: [
                      Text("POSTED ${formatter.format(widget.detail!.created)}",
                        style: const TextStyle(
                            fontSize: 11, fontWeight: FontWeight.w200),),
                      const SizedBox(width: 8,),
                      Text("By ${widget.detail!.author}",
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w400),),
                    ],),
                ),
                subtitle: Text(widget.detail!.message, style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w500),),
              ),
              Expanded( child:Stack(
                children: [
                  Padding(padding: const EdgeInsets.all(16),
                    child: StreamBuilder<List<Comments>>(
                      stream: fetchAllComments(widget.program, postId),
                      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot){

                        if(snapshot.connectionState == ConnectionState.waiting)
                        {
                          return const Center(child: CircularProgressIndicator(),);
                        } else if(snapshot.hasError)
                        {
                          return Center(child: Text("Error: ${snapshot.error}"));
                        }
                        else if(snapshot.data == null || snapshot.data!.isEmpty)
                        {
                        if (kDebugMode) {
                          print("SnapDATA++ : ${snapshot.data}");
                        }
                          return const Center(child: Text('No data found.'));
                        } else {

                          return ListView.builder(
                              shrinkWrap: true,
                              padding: const EdgeInsets.only(bottom: 200),
                              itemCount: snapshot.data!.length,
                              itemBuilder: (context, index){
                                Comments response = snapshot.data[index];
                                if (kDebugMode) {
                                  print(snapshot.data[index].message);
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(
                                      left: 4.0, right: 4.0, top: 4.0, bottom: 2.0),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 7),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: Colors.white70,
                                        border: Border.all(width: 1,
                                            color: Colors.black.withOpacity(0.2))
                                    ),
                                    child: ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor: Colors.blueGrey,
                                        backgroundImage: NetworkImage(response.photoURL),
                                        // child: Text("N"),
                                      ),
                                      title: Row(
                                        children: [
                                          Text(response.user, style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400),),
                                          const SizedBox(width: 8,),
                                          Text(formatter.format(response.created), style: const TextStyle(
                                              fontSize: 11, fontWeight: FontWeight.w200),)
                                        ],),
                                      subtitle: Text(
                                          response.message),
                                    ),
                                  ),
                                );

                              });

                        }


                      },
                    )
                    ,
                  ),



              // ListView.builder(
                  //   itemCount: 100, // Example item count
                  //   padding: EdgeInsets.only(bottom: 100), // Match the height of the Positioned container
                  //   itemBuilder: (BuildContext context, int index) {
                  //     return ListTile(title: Text('Item $index'));
                  //   },
                  // ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      // height: 100, // Ensure this matches the padding added to the bottom of the ListView
                      color: Colors.grey.withOpacity(0.6),
                      // Container content here
                      child: SingleChildScrollView(

    child: Column(
    // mainAxisSize: MainAxisSize.min,
    children: [
    SizedBox(
    child: TextFormField(
    controller: _controller,
    focusNode: _focusNode,
    keyboardType: TextInputType.multiline,
    decoration: const InputDecoration(
    hintStyle: TextStyle(color: Colors.black54),
    hintText: "Enter you feedback here",
    filled: true,
    ),
    maxLines: 4,
    maxLength: 4026,
    textInputAction: TextInputAction.done,
    validator: (String? value) {
    if (value == null || value.isEmpty) {
    return 'Please enter a value';
    }
    return null;
    },
    ),
    ),

    SizedBox(
    width: MediaQuery
        .of(context)
        .size
        .width,
    height: 50,
    child: Padding(
    padding: const EdgeInsets.all(4.0),
    child: TextButton(
    style: ButtonStyle(
    backgroundColor: MaterialStateProperty.all(
    Colors.redAccent.withOpacity(0.5)
    )),
    onPressed: () {
    commentToPost(
    _controller.text, widget.detail!.category,
    widget.detail!.userId, widget.detail!.created, context);
    _focusNode.unfocus();
    setState(() {
    _controller.text = "";
    });
    },

    child: const Text("Send Reply",
    style: TextStyle(color: Colors.white),)),
    ),
    )

    ],
    ),
    ),
                    ),
                  ),
                ],
              ),
        ),
            ],
          ),
        // persistentFooterButtons:  [
        //
        // ],
      ));


  }
}

class FeedbackDialog extends StatefulWidget {
  String? program;
  FeedbackDialog({Key? key, this.program}) : super(key: key);

  @override
  State<FeedbackDialog> createState() => _FeedbackDialogState();
}

class _FeedbackDialogState extends State<FeedbackDialog> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("${widget.program} Program"),
      content: Form(
        key: _globalKey,
        child: TextFormField(
          controller: _controller,
          keyboardType: TextInputType.multiline,
          decoration: const InputDecoration(
            hintText: "Enter message",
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
              // final collection = FirebaseFirestore.instance.collection("ch44feedback");
              // print("COllect:: $collection");
              // await collection.doc().set({
              //   'timestamp' : FieldValue.serverTimestamp(),
              //   'ch44feedback' : _controller.text,
              // });
              message = "Feedback Sent successfully";
              //
              // // final response = collection.doc().collection('ch44feedback').
              // // print("Response:: $response");
              // final  reference = FirebaseFirestore.instance;
              // var snapshot = await reference.collection('ch44feedback').get();
              // var snapshot = await reference.collection('ch44feedback').orderBy('timestamp', descending: true ).limit(1).get();
              // // var nm =   snapshot.docs.map((e) => e.id);
              // var nm =  snapshot.docs.first.data()['ch44feedback'];

              SendPostMessage(_controller.text, widget.program);
              // Navigator.pop(context);


            }catch(e){

              message = "Error when sending feedback:";

              if (kDebugMode) {
                print("error: $e");
              }



            }
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
            Navigator.pop(context);
          }
        }, child: const Text("Send Message"))
      ],
    );
  }
}


Widget LoginOPtions() {
return Padding(
  padding: const EdgeInsets.all(8.0),
  child: AlertDialog(
      contentPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.zero ,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(50.0))),
      content: Container(
          width: 400,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15)
          ),
          child:  OnboardingScreen())),
);
}

// String category, String author, String title, String description

Future<void> SendPostMessage(String message, category) async{

 if (FirebaseAuth.instance.currentUser != null){

   final user = FirebaseAuth.instance.currentUser;
   if (kDebugMode) {
   print("USER AP: ${user!.displayName} : Message $message : Category:$category");}
   // await FirebaseFirestore.instance.collection('Channel44LivePrograms')
   // await FirebaseFirestore.instance.collection('Channel44LivePrograms').doc(category).collection(category).add({})
   await FirebaseFirestore.instance.collection('Channel44LivePrograms').doc(category).collection(category).add({
     'author': user?.displayName,
     'userId': user?.uid,
     'category': category,
     'message': message,
     'photoURL':user?.photoURL,
     // 'postId':
     'created': FieldValue.serverTimestamp(),

   });

   // await FirebaseFirestore.instance
   //     .collection('Channel44LivePrograms/${category}')
   //     .doc()
   //     .collection(category)// Specifying the path directly
   //     .add({
   //   'author': user.displayName,
   //   'message': message,
   //   'created': FieldValue.serverTimestamp(),
   // });

   // CollectionReference sportCollection = FirebaseFirestore.instance.collection('ChannelLivePrograms');
   //
   // // Add a new document with Firestore-generated ID
   // await sportCollection.add({
   //   'author': user.displayName,
   //   'message': message,
   //   'created': FieldValue.serverTimestamp(), // Automatically generate timestamp
   // }).then((docRef) {
   //   print("Document added with ID: ${docRef.id}");
   // }).catchError((error) {
   //   print("Error adding document: $error");
   // });
 }



}

Stream<List<Program>> fetchProgramPosts(String category, context){
  // var snapshot = await FirebaseFirestore.instance
  //     .collection('Channel44LivePrograms')
  //     .doc(category)
  //     .collection(category)
  //     .orderBy('created', descending: true)
  //     .get();
  // print(snapshot.docs.map((doc) => Program.fromSnapshot(doc)).toList());

  return  FirebaseFirestore.instance
      .collection('Channel44LivePrograms')
      .doc(category)
      .collection(category)
      .orderBy('created', descending: true)
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) {
      return Program.fromSnapshot(doc);
    }).toList();
  });
  // return snapshot.docs.map((doc) => Program.fromSnapshot(doc)).toList();
}

Future<void> commentToPost(String message, category, userid,date, context) async {
  var userpost = await FirebaseFirestore.instance.collection("Channel44LivePrograms")
      .doc(category)
      .collection(category)
      .where('created', isEqualTo: date).get();
   // print(userpost.docs.first.id);
 var docId = userpost.docs.first.id;
 var user = FirebaseAuth.instance.currentUser;
  await FirebaseFirestore.instance.collection('Channel44LivePrograms').doc(category).collection(category).doc(docId).collection("comments").add({
      'user': user!.displayName,
      'userId': user.uid,
      'category': category,
      'message': message,
      'photoURL':user.photoURL,
      // 'postId':
      'created': FieldValue.serverTimestamp(),


  }).then((value){
 // Navigator.of(context).pop();
  });

}

Stream<List<Comments>> fetchAllComments(String? category, postId,){

  return FirebaseFirestore.instance.collection("Channel44LivePrograms")
      .doc(category)
      .collection(category!)
      .doc(postId)
      .collection('comments')
      .orderBy('created', descending: true)
      .snapshots().map((snapshot) {
    return snapshot.docs.map((e) => Comments.fromSnapshot(e)).toList();

  });
}

