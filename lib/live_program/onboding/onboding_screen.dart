import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

import 'components/animated_btn.dart';
import 'components/custom_sign_in.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  bool isSignInDialogShown = false;
  late RiveAnimationController _btnAnimationController;

  @override
  void initState() {
    _btnAnimationController = OneShotAnimation("active", autoplay: false);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: 600,
      child: Stack(
        children: [
          Positioned(
              width: MediaQuery.of(context).size.width * 1.7,
              bottom: 200,
              left: 100,
              child: Image.asset('assets/Backgrounds/Spline.png')),
          Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 10),
              )),
          const RiveAnimation.asset('assets/RiveAssets/shapes.riv'),
          Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 10),
                child: const SizedBox(),
              )),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 240),
            top: isSignInDialogShown ? -20 : 0,
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Spacer(),
                      SizedBox(
                        width: 260,
                        child: Column(children: const [
                          Text(
                            "Engage Live Interaction",
                            style: TextStyle(
                                fontSize: 60, fontFamily: "Poppins", height: 1.2),
                          ),
                          SizedBox(
                            height: 16,
                          ),
                          Text(
                              "Don't skip the chance to engage with us! Join our channel to post, chat, and interact with others. Share your thoughts and respond to fellow users' posts. Let's create a vibrant community together!")
                        ]),
                      ),
                      const Spacer(
                        flex: 4,
                      ),
                      AnimatedBtn(
                        btnAnimationController: _btnAnimationController,
                        press: () async{

                          _btnAnimationController.isActive = true;
                          // Navigator.of(context).pop();
                          setState(() {
                            isSignInDialogShown = true;
                          });
                         await Future.delayed(const Duration(milliseconds: 800), () async{
                           // setState(() {
                           //   isSignInDialogShown = true;
                           // });
                           // Navigator.of(context).pop();
                           await customSigninDialog(context, onClosed: (_) {
                             setState(() {
                               isSignInDialogShown = false;
                             });
                           });
                           Navigator.of(context).pop();
                         });




                        },
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 180.0),
                        child: Text(
                          "Purchase includes access to 30+ courses, 240+ premium tutorials, 120+ hours of videos, source files and certificates",
                          style: TextStyle(),
                        ),
                      )
                    ]),
              ),
            ),
          )
        ],
      ),
    );
  }
}
