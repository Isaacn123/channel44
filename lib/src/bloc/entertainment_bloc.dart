import 'package:rxdart/rxdart.dart';
import '../models/entertainment_model.dart';
import '../resourcess/entertainment/entertainment_repository.dart';

class EntertainmentBLoc {

  final _repository = new EntertainmentRepository();

  final _entertainmentfeeds = PublishSubject<List<EntertainmentModel>>();

  Stream<List<EntertainmentModel>> get  fetchallEntertainment => _entertainmentfeeds.stream;

   fetchallEntertainmentsFeeds() async{

     List<EntertainmentModel> entertainmentModel = await _repository.fetchallEntertainmentFeeds();

     _entertainmentfeeds.sink.add(entertainmentModel);


   }

   dispose(){
     _entertainmentfeeds.close();
   }
}

final bloc_entertainment = EntertainmentBLoc();
