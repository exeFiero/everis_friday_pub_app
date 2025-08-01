import 'package:everis_friday_pub/models/pubs.dart';
import 'package:flutter/material.dart';

class PubCard extends StatelessWidget {
  const PubCard(this.pub, {required String title, required String subtitle, required String trailing, required String imagePath});
  final Pubs pub;

  @override
  Widget build(BuildContext context) {
    
    return Card(
        child: ListTile(
      leading: CircleAvatar(
          radius: 20.0,
          backgroundColor: Colors.transparent,
          backgroundImage:
              NetworkImage('http://192.168.1.114:1337${pub.picture.url}')),
      title: Text(pub.name, textAlign: TextAlign.justify),
      subtitle: Text(pub.address),
      trailing: Text(pub.avgPrice.toString()),
      
    ));
  }
}