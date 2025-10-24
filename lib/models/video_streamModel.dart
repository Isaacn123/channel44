class VideoStreamModel {

   String Id;
   String title;
   String channelId;
   String videoThumnail;
   String channelTitle;
   String liveBroadcastContent;
   String duration;

   VideoStreamModel({required this.Id,required this.title,required this.channelId,required this.channelTitle,required this.videoThumnail,required this.liveBroadcastContent, required this.duration});


   factory VideoStreamModel.fromMap(Map<String,dynamic> snippet){

     return VideoStreamModel(
       Id: snippet['channelId'],
       title: snippet['title'],
       videoThumnail : snippet['thumbnails']['url'],
       channelTitle : snippet['channelTitle'],
       liveBroadcastContent: snippet['liveBroadcastContent'],
       duration: snippet['duration'], channelId: ''
     );

   }


 }





// "snippet": {
// "publishedAt": datetime,
// "channelId": string,
// "title": string,
// "description": string,
// "thumbnails": {
// (key): {
// "url": string,
// "width": unsigned integer,
// "height": unsigned integer
// }
// },
// "channelTitle": string,
// "tags": [
// string
// ],
// "categoryId": string,
// "liveBroadcastContent": string,
// "defaultLanguage": string,
// "localized": {
// "title": string,
// "description": string
// },
// "defaultAudioLanguage": string
// },
// "contentDetails": {
// "duration": string,