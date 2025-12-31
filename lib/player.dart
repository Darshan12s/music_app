// player.dart
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class Player extends StatefulWidget {
  const Player({super.key});

  @override
  State<Player> createState() => _PlayerState();
}

class _PlayerState extends State<Player> {
  List Songs = [
    {
      "id": 1,
      "name": "thankyou",
      "thumbnail": "https://i.ytimg.com/vi/Zef9JHvMdh8/maxresdefault.jpg",
      "Path": "songs/thankyousong.mp3",
      "artist": "sana Mohaptara",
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
          "https://static-gi.asianetnews.com/images/01jxabrkvq1zvzk29714e982e6/bfbfb-1749473316727_1200x675xt.png",
      "Path": "songs/Bangle Bangari.mp3",
      "artist": "sanjana anad",
      "genre": "Romance",
    },
    {
      "id": 5,
      "name": "mungaru maleyalli",
      "thumbnail":
          "https://supercinekannada.com/wp-content/uploads/2025/01/Mungaru-Maleyalli-Song-Lyrics-Andondittu-Kaala.jpg",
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
      "thumbnail": "https://i.ytimg.com/vi/NHUcENZofPw/maxresdefault.jpg",
      "Path": "songs/Andakaltille.mp3",
      "artist": "Ashok samarat",
      "genre": "Romance",
    },
    {
      "id": 8,
      "name": "Kavithe kavithe",
      "thumbnail":
          "https://static-gi.asianetnews.com/images/01jxabrkvq1zvzk29714e982e6/bfbfb-1749473316727_1200x675xt.png",
      "Path": "songs/kavitha.mp3",
      "artist": "Imagine Dragons",
      "genre": "Romance",
    },
    {
      "id": 9,
      "name": "ekka",
      "thumbnail":
          "https://static-gi.asianetnews.com/images/01jxabrkvq1zvzk29714e982e6/bfbfb-1749473316727_1200x675xt.png",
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
  final audioPlayer = AudioPlayer();
  bool isPlaying = false;
  Duration duration = Duration.zero;
  Duration position = Duration.zero;
  var i = null;

  @override
  void initState() {
    super.initState();
    SetAudio();

    audioPlayer.onPlayerStateChanged.listen((state) {
      setState(() {
        isPlaying = state == PlayerState.playing;
      });
    });
    audioPlayer.onPositionChanged.listen((pos) {
      setState(() {
        this.position = pos;
      });

      // setState(() {
      //   position = position;
      // });
    });
    audioPlayer.onDurationChanged.listen((dur) {
      setState(() {
        duration = dur;
      });
    });
  }

  Future SetAudio() async {
    await audioPlayer.play(AssetSource(Songs[i ?? 0]["Path"]));
  }

  @override
  Widget build(BuildContext context) {
    final routes =
        ModalRoute.of(context)?.settings.arguments as Map<String, int>;
    i = routes['index']?.toInt();
    return Scaffold(
      appBar: AppBar(
        title: Text("Music Player $routes"),
        backgroundColor: Colors.indigo,
      ),
      body: Container(
        color: Colors.grey,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              child: Image.network(Songs[i ?? 0]["thumbnail"], width: 500),
            ),
            Slider(
              min: 0,
              max: duration.inSeconds.toDouble(),
              value: position.inSeconds.toDouble(),
              onChanged: (value) async {
                await audioPlayer.seek(
                  Duration(milliseconds: (value * 100).toInt()),
                );
              },
            ),
            CircleAvatar(
              child: IconButton(
                onPressed: () async {
                  if (isPlaying == false) {
                    await audioPlayer.resume();
                    await audioPlayer.play(AssetSource(Songs[i ?? 0]["Path"]));
                  } else {
                    await audioPlayer.pause();
                  }
                },
                icon: Icon(isPlaying == false ? Icons.play_arrow : Icons.pause),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
