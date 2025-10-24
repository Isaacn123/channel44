
import '../entertainment/entertainment_api_providor.dart';
import '../../models/entertainment_model.dart';
import 'dart:async';

class EntertainmentRepository {

  final _entertainmentProvider = new EntertainmentApiProvider();

  Future<List<EntertainmentModel>> fetchallEntertainmentFeeds () => _entertainmentProvider.fetchAllEntertainments();

}