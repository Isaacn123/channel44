
import 'package:cloud_firestore/cloud_firestore.dart';

class Program {
  final String id;
  final String author;
  final String category;
  final String message;
  final String userId;
  final String photoURL;
  final DateTime created;

  Program({
    required this.id,
    required this.author,
    required this.category,
    required this.userId,
    required this.message,
    required this.photoURL,
    required this.created,
  });

  factory Program.fromSnapshot(QueryDocumentSnapshot snapshot) {
    return Program(
      id: snapshot.id,
      author: snapshot['author'],
      message: snapshot['message'],
      userId: snapshot['userId'],
      category: snapshot['category'],
      photoURL: snapshot['photoURL'],
      created: snapshot['created'].toDate(), // Converts Firestore Timestamp to DateTime
    );
  }
}
