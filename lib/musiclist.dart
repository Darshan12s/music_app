// musiclist.dart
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
    {
      "id": 4,
      "name": "Bangle Bangari",
      "thumbnail":
          "https://c.saavncdn.com/507/Bangle-Bangari-From-Ekka-Kannada-2025-20250607142729-500x500.jpg",
      "Path": "songs/Bangle Bangari.mp3",
      "artist": "sanjana anad",
      "genre": "Romance",
    },
    {
      "id": 5,
      "name": "mungaru maleyalli",
      "thumbnail":
          "https://lh3.googleusercontent.com/JjSm7DQuK0KYUcDzXCOMmir9GduyjX43wfhIdmjjbE0YBshpMZPHh9HDCqKXk9COYBq6x4iWFZ-wEfnozA",
      "Path": "songs/mungaru maleyalli.mp3",
      "artist": "aditi prabhudeva",
      "genre": "Romance",
    },
    {
      "id": 6,
      "name": "Cotton candy",
      "thumbnail":
          "https://supercinekannada.com/wp-content/uploads/2025/01/Cotton-Candy-Kannada-Song-Lyrics-Chandan-Shetty.jpg",
      "Path": "Cotton candy.mp3",
      "artist": "Chandan/Sushmitha Gopinath",
      "genre": "Romance",
    },
    {
      "id": 7,
      "name": "Andakaltille",
      "thumbnail":
          "https://tse4.mm.bing.net/th?id=OIP.282vE6Jc0O_7iKQoC7_uRQHaNJ&pid=Api&P=0&h=180",
      "Path": "songs/Andakaltille.mp3",
      "artist": "Ashok samarat",
      "genre": "Romance",
    },
    {
      "id": 8,
      "name": "Kavithe kavithe",
      "thumbnail": "https://i.ytimg.com/vi/gGphsdPJsUQ/maxresdefault.jpg",
      "Path": "songs/kavitha.mp3",
      "artist": "Imagine Dragons",
      "genre": "Romance",
    },
    {
      "id": 9,
      "name": "ekka",
      "thumbnail":
          "https://c.saavncdn.com/507/Bangle-Bangari-From-Ekka-Kannada-2025-20250607142729-500x500.jpg",
      "Path": "ekka.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 10,
      "name": "Bayasibayasibaa",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "song2.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 11,
      "name": "thankyou3",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "song2.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 12,
      "name": "thankyou3",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "song2.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 13,
      "name": "thankyou3",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "song2.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 14,
      "name": "thankyou3",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "song2.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 15,
      "name": "thankyou3",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "song2.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 16,
      "name": "thankyou3",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "song2.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 17,
      "name": "thankyou3",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "song2.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 18,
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
                          arguments: {'index': index},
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