import '../models/world_news_model.dart';
import 'package:rxdart/rxdart.dart';
import '../resourcess/worldnews/worldnew_repository.dart';

class WorldNewsBloc{

  final _repository = new  WorldnewsRespository();

  final _worldnewsFetcherBloc = PublishSubject<List<WorldNewsModel>>();

  Stream<List<WorldNewsModel>> get allWorldNews =>  _worldnewsFetcherBloc.stream;


  fetchAllWorldNewsFeeds() async{

    List<WorldNewsModel> worldnewsModel = await _repository.fetchAllWorldFeeds();
       _worldnewsFetcherBloc.sink.add(worldnewsModel);
  }


  dispose(){
    _worldnewsFetcherBloc.close();
  }


}


final worldbloc = WorldNewsBloc();