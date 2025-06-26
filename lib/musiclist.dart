import 'package:flutter/material.dart';

class Musiclist extends StatefulWidget {
  const Musiclist({super.key});

  @override
  State<Musiclist> createState() => _MusiclistState();
}

class _MusiclistState extends State<Musiclist> {
  List Songs = [
    {
      "id": 1,
      "name": "thankyou",
      "thumbnail": "https://i.ytimg.com/vi/Zef9JHvMdh8/maxresdefault.jpg",
      "Path": "songs/thankyousong.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 2,
      "name": "thankyou1",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "songs/thankyousong1.mp3",
      "artist": "Imagine Dragons",
      "genre": "Romance",
    },
    {
      "id": 3,
      "name": "thankyou3",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "song2.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Music List"), backgroundColor: Colors.indigo),
      body: Container(
        child: ListView.builder(
          itemCount: Songs.length,
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.network(Songs[index]["thumbnail"], width: 100),
                  Column(
                    children: [
                      Text(
                        Songs[index]["name"],
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(Songs[index]["artist"]),
                    ],
                  ),
                  CircleAvatar(
                    child: IconButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          "/player",
                          arguments: {'index':index},
                        );
                      },
                      icon: Icon(Icons.play_arrow),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
