import 'dart:convert';
import 'dart:io';

// import 'package:background_fetch/background_fetch.dart';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:channel44/src/ui/local_news_list.dart';
import 'package:flutter/material.dart';
import 'package:channel44/pages/slashScreeen.dart';
import 'package:flutter/services.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:channel44/pages/RoutePages.dart';
/// This "Headless Task" is run when app is terminated.
// void backgroundFetchHeadlessTask(String taskId) async {
//   print('[BackgroundFetch] Headless event received.');
//   BackgroundFetch.finish(taskId);
// }
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
  );

  ByteData data = await PlatformAssetBundle().load('assets/cer/lets-encrypt-r3.pem');
  SecurityContext.defaultContext.setTrustedCertificatesBytes(data.buffer.asUint8List());
  final TrackingStatus status = await AppTrackingTransparency.requestTrackingAuthorization();


runApp(channel44app(status:status));

// BackgroundFetch.registerHeadlessTask(backgroundFetchHeadlessTask);

}

class channel44app extends StatefulWidget{
  final TrackingStatus?  status;
  channel44app({this.status});
  static final GlobalKey<NavigatorState> navigatorState = GlobalKey<NavigatorState>();
  @override
  _channel44appState createState() => _channel44appState();
}

class _channel44appState extends State<channel44app> {


  @override
  void initState() {
    // TODO: implement initState
    _initiateOneSignle();
  }


  @override
  Widget build(BuildContext context) {
    String statusText;

    switch (widget.status) {
      case TrackingStatus.authorized:
        statusText = "Tracking Status Authorized";
        break;
      case TrackingStatus.denied:
        statusText = "Tracking Status Denied";
        break;
      case TrackingStatus.notDetermined:
        statusText = "Tracking Status Not Determined";
        break;
      case TrackingStatus.notSupported:
        statusText = "Tracking Status not Supported";
        break;
      default:
        statusText = "Tracking Status Authorized";
        break;
    }
    final globalKey = GlobalKey<NavigatorState>();
    // TODO: implement build
    return MaterialApp(
      title: "Myapp",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          primarySwatch: Colors.red,
          platform: TargetPlatform.iOS
      ),
      home: SplashScreen(),
      navigatorKey: channel44app.navigatorState,
    );
  }

  _initiateOneSignle() async {
    //Remove this method to stop OneSignal Debugging
    // OneSignal.shared.setLogLevel
    OneSignal.Debug.setLogLevel(OSLogLevel.error);

    OneSignal.initialize(
      "c8b02172-a135-4a81-8406-fea83e643d13",
      // iOSSettings: {
      //   OSiOSSettings.autoPrompt: false,
      //   OSiOSSettings.inAppLaunchUrl: false
      // }
    );

    OneSignal.Debug.setAlertLevel(OSLogLevel.none);
    OneSignal.Notifications.requestPermission(true).then((value) {
      print("signal value: $value");

      //   var data = value.notification.payload.additionalData;
      //   // String launchUrl = result.notification.payload.launchUrl;
      //   // Map<String, dynamic> user = jsonDecode(data);
      //   print("DATAURLLL::::");
      //   print("OneSignalExample, launchUrl set with value: $data");
      //
      //   print("DATA::::");
      //   print(data['myappurl']);
      //   if( data != null){
      //     Navigator.of(context).pushReplacement(
      //         MaterialPageRoute(builder: (context) => RoutePage())
      //     );
      //   }
      // });
      // OneSignal.Notifications.displayNotification();
      // OneSignal.sha.setNotificationOpenedHandler((OSNotificationOpenedResult notification) {
      //   OneSignal.shared.setInFocusDisplayType(OSNotificationDisplayType.notification);
      // });

      // OneSignal.shared.setInFocusDisplayType(OSNotificationDisplayType.notification);
      //OneSignal.shared.setNotificationReceivedHandler(_handleNotificationReceived);


// The promptForPushNotificationsWithUserResponse function will show the iOS push notification prompt. We recommend removing the following code and instead using an In-App Message to prompt for notification permission
//     await OneSignal.shared.promptUserForPushNotificationPermission(fallbackToSettings: true);

      // OneSignal.Location.requestPermission();

      // OneSignal.shared.setNotificationOpenedHandler((OSNotificationOpenedResult openedResult) async{
      //   try{
      //     var id = await openedResult.notification.payload.additionalData['data_id'];
      //     Navigator.of(context).push(MaterialPageRoute(
      //       builder: (context) => LocalNewsList.newInstance('$id')
      //     ));
      //   } catch ( e, stacktrace){
      //     log(e);
      //   }
      // });

      // OneSignal.shared.setNotificationReceivedHandler((OSNotification notification) {
      //   // will be called whenever a notification is received
      // });

      // OneSignal.shared.setNotificationOpenedHandler((OSNotificationOpenedResult result) {
      //   // will be called whenever a notification is opened/button pressed.
      //
      //  // OSNotificationAction actionType = result.action.type;

      //  var data = result.notification.payload.additionalData;
      // // String launchUrl = result.notification.payload.launchUrl;
      // // Map<String, dynamic> user = jsonDecode(data);
      //   print("DATAURLLL::::");
      //   print("OneSignalExample, launchUrl set with value: $data");
      //
      //   print("DATA::::");
      //   print(data['myappurl']);
      //   if( data != null){
      //    Navigator.of(context).pushReplacement(
      //        MaterialPageRoute(builder: (context) => RoutePage())
      //     );
      //   }
      // Navigator.of(context).push(MaterialPageRoute(
      //           builder: (context) => LocalNewsList()
      //         ));
      // });

      // OneSignal.shared.setPermissionObserver((OSPermissionStateChanges changes) {
      //   // will be called whenever the permission changes
      //   // (ie. user taps Allow on the permission prompt in iOS)
      // });
      //
      // OneSignal.shared.setSubscriptionObserver((OSSubscriptionStateChanges changes) {
      //   // will be called whenever the subscription changes
      //   //(ie. user gets registered with OneSignal and gets a user ID)
      // });
      //
      // OneSignal.shared.setEmailSubscriptionObserver((OSEmailSubscriptionStateChanges emailChanges) {
      //   // will be called whenever then user's email subscription changes
      //   // (ie. OneSignal.setEmail(email) is called and the user gets registered
      // });

// For each of the above functions, you can also pass in a
// reference to a function as well:


      // }

      // void _handleNotificationReceived(OSNotification notification){
      // }
    });
  }
}

