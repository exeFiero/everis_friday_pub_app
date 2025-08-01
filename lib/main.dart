// ignore_for_file: prefer_const_constructors, use_super_parameters, unnecessary_null_comparison
// ignore_for_file: prefer_const_literals_to_create_immutables

import 'dart:convert';
import 'package:everis_friday_pub/affordable_pubs_screen.dart';
import 'package:everis_friday_pub/models/pubs.dart';
import 'package:flutter/material.dart';
import 'package:everis_friday_pub/pub_card.dart';
import 'package:http/http.dart';

void main() => runApp(EverisFridayApp());

class EverisFridayApp extends StatefulWidget {
  const EverisFridayApp({Key? key}) : super(key: key);

  @override
  EverisFridayState createState() => EverisFridayState();
}

class EverisFridayState extends State<EverisFridayApp> {
  final List<Pubs> _listPubs = <Pubs>[];
  late Future<String> futurePubs;

  @override
  void initState() {
    super.initState();
    futurePubs = getPubs(_listPubs);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Everis Fridays Pub',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Everis Fridays Pub'),
          backgroundColor: Color.fromARGB(255, 255, 0, 0),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(child: _buildPubs()),

            // Botón para navegar a AffordablePubsScreen
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Builder(
                builder: (buttonContext) => ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: const Color.fromARGB(255, 255, 0, 0),
                  ),
                  onPressed: () {
                    Navigator.push(
                      buttonContext,
                      MaterialPageRoute(
                        builder: (context) => AffordablePubsScreen(),
                      ),
                    );
                  },
                  child: Text('Show Affordable Pubs'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPubs() {
    return FutureBuilder<String>(
      future: futurePubs,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          return ListView.builder(
            itemCount: _listPubs.length,
            itemBuilder: (context, index) {
              final pub = _listPubs[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 20.0,
                    backgroundColor: Colors.transparent,
                    backgroundImage: NetworkImage(
                      'http://192.168.1.114:1337${pub.picture.url}',
                    ),
                  ),
                  title: Text(pub.name, textAlign: TextAlign.justify),
                  subtitle: Text(pub.address),
                  trailing: Text('€${pub.avgPrice.toString()}'),
                ),
              );
            },
          );
        }
      },
    );
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Future<String> getPubs(_listPubs) async {
    final Response response = await get(
      Uri.parse('http://192.168.1.114:1337/api/pubs'),
    );

    if (response.statusCode == 200) {
      List<dynamic> pubsListRaw = jsonDecode(response.body);
      for (var i = 0; i < pubsListRaw.length; i++) {
        _listPubs.add(Pubs.fromJson(pubsListRaw[i]));
      }

      return "Success!";
    } else {
      throw Exception('Failed to load data');
    }
  }
}
