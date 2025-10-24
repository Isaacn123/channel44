
import 'package:rxdart/rxdart.dart';
import 'dart:async';
import '../models/health_model.dart';
import '../resourcess/health/health_repsitory.dart';

class HealthBloc {

  final _respository = new HealthRepository();

  final _fetchHealthFeeds = PublishSubject<List<HealthModel>>();

  Stream<List<HealthModel>> get  fetchallHealth => _fetchHealthFeeds.stream;

  fetchallHealthFeeds () async {

    List<HealthModel> fetchHealth = await _respository.fetchHealthFeeds();

    _fetchHealthFeeds.sink.add(fetchHealth);
  }

  dispose(){
    _fetchHealthFeeds.close();
  }

}

final bloc_health = HealthBloc();
