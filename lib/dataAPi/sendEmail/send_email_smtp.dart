

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SendEmailSmtp {

  static const String _SMTPApiKey = '631e7dfbebecbfd2dd16e99f93fccff1';
  String apiKey = 'YOUR_TURBOSMTP_API_KEY';
  String authuser =  "info@yeshualifeug.com";
  String authpass =  "r4rqU2Xa";
  String subject = 'Test Email';
  String message = 'This is a test email from Flutter using TurboSMTP!';


  Future<void> sendEmail ({
    String authuser =  "info@yeshualifeug.com",
    String authpass =  "r4rqU2Xa",
    String from = 'your-email@example.com',
    String to = 'recipient@example.com',
    String subject = 'Test Email',
    String message = 'This is a test email from Flutter using TurboSMTP!',
    String html = "This is <b>HTML</b> version of the message."

}) async{

    try{
      var body = {
        'authuser':authuser,
        'authpass': authpass,
        'from': from,
        'to': to,
        'subject': subject,
        'content': message,
        "html_content": html
      };
      if (kDebugMode) {
        print("BODY::$body");
      }

      // var response = await http.post(
      //     Uri.https('api.turbo-smtp.com','/api/v2/mail/send'),
      //     headers: {
      //        // 'Content-Type': 'application/json',
      //        'Authorization': 'Bearer $_SMTPApiKey',
      //        // 'Content-Type': 'application/json'
      //     },
      //     body: json.encode(body)
      // );

      var headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer 631e7dfbebecbfd2dd16e99f93fccff1'
      };

      var request = http.Request('POST', Uri.parse('https://api.turbo-smtp.com/api/v2/mail/send'));

      request.body = json.encode({
        "authuser": "info@yeshualifeug.com",
        "authpass": "r4rqU2Xa",
        "from": "info@yeshualifeug.com",
        "to": "nsambai72@gmail.com",
        "subject": "This is a test message",
        "content": "This is plain text version of the message.",
        "html_content": "This is <b>HTML</b> version of the message."
      });

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      if (kDebugMode) {
        print(response);
      }
      if (response.statusCode == 200 || response.statusCode == 201){
        // var snackbar =
        // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("sent successfully")));
        //
        if (kDebugMode) {
          print('Email sent successfully');
        }
      }else{
        if (kDebugMode) {
          print('Failed body: ${body}');
          print('Failed to send email: ${response.statusCode}');
        }
      }

    } catch (e) {
      if (kDebugMode) {
        print("Error sending email: $e");
      }
    }

}
}