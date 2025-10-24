import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import 'sign_in_form.dart';

Future<Object?> customSigninDialog(BuildContext context,
    {required ValueChanged onClosed}) {
  return showGeneralDialog(
      barrierDismissible: true,
      barrierLabel: "Sign up",
      context: context,
      transitionDuration: const Duration(milliseconds: 400),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        Tween<Offset> tween = Tween(begin: const Offset(0, -1), end: Offset.zero);
        return SlideTransition(
            position: tween.animate(
                CurvedAnimation(parent: animation, curve: Curves.easeInOut)),
            child: child);
      },
      pageBuilder: (context, _, __) => Center(
            child: Container(
              height: 620,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.95),
                  borderRadius: const BorderRadius.all(Radius.circular(40))),
              child: Scaffold(
                backgroundColor: Colors.transparent,
                resizeToAvoidBottomInset:
                    false, // avoid overflow error when keyboard shows up
                body: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Column(children: [
                      const Text(
                        "Sign In",
                        style: TextStyle(fontSize: 34, fontFamily: "Poppins"),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text(
      "Sign in now to begin chatting and connecting with our community. Your voice matters – join the conversation today!",
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SignInForm(),
                      Row(
                        children: const [
                          Expanded(
                            child: Divider(),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              "OR",
                              style: TextStyle(color: Colors.black26),
                            ),
                          ),
                          Expanded(
                            child: Divider(),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.0),
                        child: Text(
                                  "Sign up with Email, Apple or Google",
                                  style: TextStyle(color: Colors.black54)),
                                   ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {},
                              icon: SvgPicture.asset(
                                "assets/icons/email_box.svg",
                                height: 64,
                                width: 64,
                              )),
                          IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {
                                appleLogin();
                              },
                              icon: SvgPicture.asset(
                                "assets/icons/apple_box.svg",
                                height: 64,
                                width: 64,
                              )),
                          IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {
                                // dialo
                                Navigator.of(context).pop();

                                Future.microtask(() {
                                  // Start the Google sign-in process
                                  googleLogin();
                                });
                              },
                              icon: SvgPicture.asset(
                                "assets/icons/google_box.svg",
                                height: 64,
                                width: 64,
                              ))
                        ],
                      )
                    ]),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: -48,
                      child: GestureDetector(
                        onTap: (){
                     Navigator.pop(context);
                        },
                        child: const CircleAvatar(
                          radius: 16,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.close, color: Colors.black),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          )).then(onClosed);
}



 Future googleLogin() async {
  final GoogleSignInAccount? googleSignInAccount = await GoogleSignIn(
    scopes: [
      'email',
    ],
    clientId: ''
  ).signIn();
  GoogleSignInAuthentication? googleAuth = await googleSignInAccount?.authentication;

 final credentials = GoogleAuthProvider.credential(
   accessToken: googleAuth?.accessToken,
   idToken: googleAuth?.idToken
 );

 try{

   final userCredentials = await FirebaseAuth.instance.signInWithCredential(credentials);
   if (kDebugMode) {
     print("USER $userCredentials}");
   }
   return userCredentials;

 }on FirebaseAuthException catch (e) {

 switch(e.code){
   
   case "provider-already-linked":
     print("The provider has already been linked to the user.");
   break;
   case "invalid-credential":
     print("The provider's credential is not valid.");
     break;
   case "credential-already-in-use":
     print("The account corresponding to the credential already exists, "
         "or is already linked to a Firebase User.");
     break;
 // See the API reference for the full list of error codes.
   default:
     print("Unknown error.");
 }

 }


 }

 Future appleLogin() async {
  // final AppleLogoPainter logoPainter = AppleLogoPainter(color: color)
   final applecredentials = await SignInWithApple.getAppleIDCredential(scopes:[
     AppleIDAuthorizationScopes.email,
     AppleIDAuthorizationScopes.fullName,
   ]);
   
   try{
     // var appleCredential = FirebaseAuth.instance.signInWithCredential(credentials)


     final oAuthprovider = OAuthProvider('apple.com');
     final credentials = oAuthprovider.credential(
       idToken: applecredentials.identityToken,
       accessToken: applecredentials.authorizationCode
     );

     final userCredentials = await FirebaseAuth.instance.signInWithCredential(credentials);

     final firebaseUser = userCredentials.user!;


       final fullName = applecredentials;
       if (fullName != null &&
           fullName.givenName != null &&
           fullName.familyName != null) {
         final displayName = '${fullName.givenName} ${fullName.familyName}';
         await firebaseUser.updateDisplayName(displayName);

     }

       print("USER UPDATED : ${firebaseUser}");

   }on FirebaseAuthException catch (e) {
     
   }
 }
