import '../health/health_api_provider.dart';
import 'dart:async';
import '../../models/health_model.dart';

class HealthRepository {

  final _providerhelth = new HealthAPiProvider();

  Future<List<HealthModel>>  fetchHealthFeeds() => _providerhelth.fetchHelthFeeds();
}