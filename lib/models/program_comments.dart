

import 'package:cloud_firestore/cloud_firestore.dart';

class Comments {

  final String id;
  final String user;
  final String category;
  final String message;
  final String userId;
  final String photoURL;
  final DateTime created;

  Comments({
  required this.id,
  required this.user,
  required this.category,
  required this.userId,
  required this.message,
  required this.photoURL,
  required this.created,
  });

  factory Comments.fromSnapshot(QueryDocumentSnapshot snapshot) {
  return Comments(
  id: snapshot.id,
  user: snapshot['user'],
  message: snapshot['message'],
  userId: snapshot['userId'],
  category: snapshot['category'],
  photoURL: snapshot['photoURL'],
  created: snapshot['created'].toDate(), // Converts Firestore Timestamp to DateTime
  );
  }
  

}