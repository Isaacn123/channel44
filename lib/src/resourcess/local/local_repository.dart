import '../local/local_api_provider.dart';
import '../../models/local_model.dart';
import 'dart:async';

class LocalNewsRepository{

  final _localproviderfeeds  = new LocalApiProvider();

  Future<List<LocalModel>>  fetchallLocalNews()  => _localproviderfeeds.fetchLocalFeeds();
}