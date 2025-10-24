
import 'package:flutter/material.dart';


class IsaacCustomList extends StatelessWidget{
  final String title;
  final String subTitle;
  final String date;
  final String PublishedDate;





  const IsaacCustomList({ Key? key , required this.title, required this.date, required this.PublishedDate, required this.subTitle}): super(key:key);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[

        Expanded(
          flex: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text( title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold, ),
              ),
              const Padding(padding: EdgeInsets.only(bottom: 2)),

              Text(
                subTitle,
                maxLines: 2,
                style:  const TextStyle(fontSize: 12,
                color:  Colors.black54),
                overflow: TextOverflow.ellipsis,
              ),

            ],
          ),

        ),
   const SizedBox(height: 5,),
        Expanded(
          flex: 1,
          child: Column(
            crossAxisAlignment:  CrossAxisAlignment.start,
            children: <Widget>[
              Text(date,
              overflow:TextOverflow.ellipsis,
              maxLines: 1,
              style: const TextStyle(fontWeight: FontWeight.bold),),

              const Padding(padding: EdgeInsets.only(bottom: 2.0)),
              Text(PublishedDate,
                  style:  const TextStyle( fontSize: 12, color: Colors.black54),)
            ],
          ),
        )
      ],
    );
  }
}

class isaacImageWrapper extends StatelessWidget{

  Widget image;
  final String title;
  final String subTitle;
  final String date;
  final String PublishedDate;

  isaacImageWrapper({Key? key, required this.image, required  this.title,  required this.subTitle, required  this.date, required  this.PublishedDate}): super(key:key);



  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
       padding:  const EdgeInsets.symmetric(vertical: 10),
      child:  SizedBox(
        height:  100,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              child: AspectRatio(
                aspectRatio: 1.6,
                child: image,
              ),
            ),
            SizedBox(width: 10,),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0.0, 2, 0.0),
                child: IsaacCustomList(
                  title: title,
                  subTitle: subTitle,
                  date: date,
                  PublishedDate: PublishedDate,
                ),

              ),
            )
          ],
        ),
      ),

    );
  }
}